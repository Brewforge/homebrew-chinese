#!/bin/bash

set -euo pipefail

repo="${GITHUB_REPOSITORY:-Brewforge/homebrew-chinese}"
run_url="${GITHUB_SERVER_URL:-https://github.com}/$repo/actions/runs/${GITHUB_RUN_ID:-0}"
summary="${GITHUB_STEP_SUMMARY:-/dev/null}"
label="bump失败"
label_color="FBCA04"
assignee="${BUMP_ASSIGNEE:-Oscaner}"
bump_options=(--verbose)

echo "> Running brew livecheck..."

items=$(brew livecheck --tap brewforge/chinese --extract-plist --full-name --json || echo "[]")

# Tracking issues are the memory of this script: one open issue per cask that
# cannot be bumped, closed automatically once livecheck resolves again. They are
# read once up front because recovery is checked for every cask, and a `gh` call
# per cask would dominate the run.
issues_file=$(mktemp)
trap 'rm -f "$issues_file"' EXIT

issue_for() {
  local cask="${1##*/}"
  # Exact title suffix: a substring search for `foo` also matches `foo-cn`.
  awk -F'\t' -v cask="$cask" '$2 == cask { print $1; exit }' "$issues_file"
}

# A fence only opens a code block at the start of its own line, so the body is
# assembled line by line instead of gluing `：``` inside the first sentence.
body_with_block() {
  printf '%s\n\n```\n%s\n```\n' "$1" "$2"
}

report_failure() {
  local item="$1" reason="$2" number
  number=$(issue_for "$item")
  if [ -n "$number" ]; then
    gh issue comment "$number" --repo "$repo" \
      --body "$(body_with_block "仍在失败（[运行日志]($run_url)）。" "$reason")" >/dev/null || true
    echo "> Commented on issue #$number"
  else
    gh issue create --repo "$repo" --label "$label" --assignee "$assignee" \
      --title "bump 失败：${item##*/}" \
      --body "$(body_with_block "自动创建：[运行日志]($run_url)
自动关闭条件：该 cask 的 livecheck 恢复后能正常 bump（或本来就无需 bump）。" "$reason")" \
      >/dev/null || echo "::warning::could not open issue for $item"
  fi
}

# An issue records "this cask cannot be bumped", so once livecheck resolves
# again the record is stale: either a bump went through, or upstream is already
# the cask's version. Leaving those open would pin a one-off livecheck blip
# (timeout, user agent fallback) to the issue list forever.
report_success() {
  local item="$1" why="$2" number
  number=$(issue_for "$item")
  [ -n "$number" ] || return 0
  gh issue close "$number" --repo "$repo" --reason completed \
    --comment "${why}（[运行日志]($run_url)），自动关闭。" >/dev/null || true
  echo "> Closed issue #$number"
}

gh label create "$label" --repo "$repo" --color "$label_color" \
  --description "brew bump-cask-pr 失败，需人工处理" --force >/dev/null 2>&1 || true

# Abort instead of guessing: without the snapshot every failure would open a
# duplicate issue next to the one that already tracks it.
if ! gh issue list --repo "$repo" --state open --label "$label" --limit 1000 \
  --json number,title \
  --jq '.[] | "\(.number)\t\(.title | sub("^bump 失败： *"; ""))"' >"$issues_file"; then
  echo "::error::could not list open '$label' issues; aborting to avoid duplicate issues"
  exit 1
fi

bumped=()
failed=()
failed_versions=()
failed_reasons=()
skipped=0

# `brew livecheck` spends one request per cask with a hard 15s cap and no
# retries, so a runner-side network blip is indistinguishable from a broken
# cask. Retry the failures before reporting anything: a transient timeout must
# not open an issue or comment on an existing one.
retry_livecheck() {
  local full_name result recovered attempt
  full_name=$(jq -r '.cask' <<<"$1")
  for attempt in 1 2; do
    sleep 5
    result=$(brew livecheck --cask "$full_name" --json 2>/dev/null || true)
    recovered=$(jq -c '.[0] // empty' <<<"$result" 2>/dev/null || true)
    [ -n "$recovered" ] || continue
    [ "$(jq -r '.status // "ok"' <<<"$recovered")" = "error" ] && continue
    printf '%s\n' "$recovered"
    return 0
  done
  return 1
}

read_version_fields() {
  local obj="$1"
  status=$(jq -r '.status // "ok"' <<<"$obj")
  current=$(jq -r '.version.current' <<<"$obj")
  latest=$(jq -r '.version.latest' <<<"$obj")
  outdated=$(jq -r '.version.outdated' <<<"$obj")
  newer=$(jq -r '.version.newer_than_upstream' <<<"$obj")
}

while IFS= read -r item_obj; do
  item=$(jq -r '.cask' <<<"$item_obj")
  read_version_fields "$item_obj"

  echo "---"

  if [ "$status" = "error" ] && retried=$(retry_livecheck "$item_obj"); then
    echo -e "$item: \033[0;33mlivecheck failed once, recovered on retry\033[0m"
    item_obj="$retried"
    read_version_fields "$item_obj"
  fi

  if [ "$status" = "skipped" ]; then
    message=$(jq -r '.messages[0]' <<<"$item_obj")
    echo -e "$item: \033[0;31m$message\033[0m"
    skipped=$((skipped + 1))
    # `skip` is a decision written into the cask itself, not a flake: the cask
    # says it cannot be checked automatically, so a "cannot bump" issue is the
    # expected state and would otherwise stay open forever.
    report_success "$item" "livecheck 已在 cask 中标记 skip（${message}），改为人工跟进"
    continue
  fi

  if [ "$outdated" = "false" ]; then
    echo -e "$item: \033[0;32mUp-to-date\033[0m"
    report_success "$item" "livecheck 已恢复，上游 ${current} 与 cask 一致，无需 bump"
    continue
  fi

  if [ "$newer" = "true" ]; then
    echo -e "$item: \033[0;33mNewer than upstream\033[0m"
    continue
  fi

  echo "> Bumping $item from $current to $latest..."

  if [ "$latest" = "null" ]; then
    echo "$item_obj"
    cat "$(brew edit --cask "$item" --print-path)"
    echo -e "\033[0;31m> Error: version.latest is null\033[0m"
    # Carry livecheck's own message (timeout, 404, ...) into the issue: the
    # generic sentence alone tells the maintainer nothing actionable.
    detail=$(jq -r '(.messages // []) | join("; ")' <<<"$item_obj")
    reason="version.latest is null (livecheck returned nothing)"
    [ -z "$detail" ] || reason="${reason}：${detail}"
    failed+=("$item")
    failed_versions+=("unknown")
    failed_reasons+=("${reason//|/\\|}")
    report_failure "$item" "$reason"
    continue
  fi

  echo "* Running brew bump-cask-pr $item --version=$latest ${bump_options[*]}..."

  # Upstream flakiness (mirror 404, reset CDN connection, republished artifact)
  # must not abort the whole run: record it, keep bumping the rest, fail at the
  # end so the run stays visible.
  if output=$(brew bump-cask-pr "$item" --version="$latest" "${bump_options[@]}" 2>&1); then
    printf '%s\n' "$output"
    echo "> Done for $item"
    bumped+=("$item")
    report_success "$item" "已能正常 bump 到 ${latest}"
  else
    printf '%s\n' "$output"
    reason=$(printf '%s\n' "$output" | grep -E 'Download failed|curl: \(|SHA-256 mismatch|is not reachable|differs from|exception while auditing|##\[error\]' \
      | tail -1 | cut -c1-200)
    reason=${reason:-unknown error}
    echo "::warning::bump failed for $item: $reason"
    failed+=("$item")
    failed_versions+=("$latest")
    failed_reasons+=("${reason//|/\\|}")
    report_failure "$item" "$reason"
  fi
done < <(jq -c '.[] | select(.cask != null)' <<<"$items")

echo "---"
echo "bumped ${#bumped[@]}, failed ${#failed[@]}, skipped $skipped"

{
  echo "## bump 结果"
  echo
  echo "- 已 bump：${#bumped[@]}"
  echo "- 失败：${#failed[@]}"
  echo "- livecheck skipped：$skipped"
  echo
  if [ "${#failed[@]}" -gt 0 ]; then
    echo "| cask | 目标版本 | 错误 |"
    echo "| --- | --- | --- |"
    for i in "${!failed[@]}"; do
      echo "| \`${failed[$i]##*/}\` | ${failed_versions[$i]} | ${failed_reasons[$i]} |"
    done
    echo
    echo "失败项均已登记到 [\`$label\`](https://github.com/$repo/labels/$(printf '%s' "$label" | jq -sRr @uri)) 标签的 issue；恢复后自动关闭。"
  else
    echo "本轮无失败。"
  fi
} >>"$summary"

if [ "${#failed[@]}" -gt 0 ]; then
  exit 1
fi