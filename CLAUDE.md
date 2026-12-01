# Brewforge Chinese

Homebrew tap (`brewforge/chinese`)，为中国用户提供 cask 定义。

## 仓库结构

```text
Casks/{首字母}/{cask-name}.rb   # 所有 cask 文件按首字母分目录
assets/                         # README 用的 SVG 徽章
  a.svg = 开源, b.svg = 闭源
  1.svg = 免费, 2.svg = 买断, 3.svg = 订阅
```

## Cask 文件格式（字段顺序）

```ruby
cask "name" do
  arch arm: "...", intel: "..." # 多架构时

  version "x.y.z"
  sha256 arm:   "...",
         intel: "...."

  url "..."
  name "显示名称"
  desc "描述"
  homepage "https://.../"

  livecheck do
    "..." # GitHub 项目用 strategy :github_latest
  end

  # 如果 app 自更新
  depends_on macos: ">= :版本"

  app "AppName.app"

  preflight_steps do # 未签名 app 需要
    run "xattr -cr {{staged_path}}/AppName.app"
  end

  zap trash: [
    "...",
    "....",
  ]
end
```

## 收录判据

按以下顺序判断一个新软件请求（issue 模板 `新软件`）该不该收、怎么收：

1. **App Store 有 macOS 版 → 不收 cask，建议用 `mas`**。判定：

   ```console
   $ curl -s "https://itunes.apple.com/lookup?id=<app-id>&country=cn"
   kind=mac-software                      # macOS 应用，可用 mas install <app-id>
   kind=software + supportedDevices 含 MacDesktop-*   # iOS 应用可在 Apple Silicon 运行，同样用 mas
   kind=software 且不含 MacDesktop-*      # iOS only，mas 不适用
   ```

   `mas` 自带更新，比 cask 更省事；收 cask 只在 App Store 没有 macOS 版时才有意义。

2. **分发地址必须能自动化**：免鉴权直链，或有公开版本清单（`latest.json` / appcast / GitHub releases）。两者都没有就不收——cask 无法在安装时调接口换地址。

3. **签名/会话链接不可用**：带 `auth_key`、`SESSID`、`signature` 等参数的下载地址会过期，写进 `url` 当天就可能失效（见 #1308）。

4. **`sha256 :no_check` 不作为默认选择**：优先固定 `sha256`。只有上游确实只给滚动文件名、且没有版本清单时，才用 `version :latest` + `sha256 :no_check`，并在 PR 描述里写明理由。

5. 上游长期不活跃、或下载地址已消失的请求，先在 issue 里给出核查证据（最后提交/发布时间、链接状态码），再决定关闭还是留开等上游。

## 提交规范

- 新增/更新 cask + README 改动合并为一个 commit
- 格式：`cask-name version`，如 `macoptimizer 4.0.6`

## README 表格分类

- AI 工具、代理工具、通用软件、外语学习、开源软件镜像
- 揭榜区：有已知问题的 cask

## 开发者参考

- Discussion #1: `brew create --cask --set-name [名] --set-version [版本] --tap=brewforge/chinese [URL]`
- 检查：`brew style --fix [桶名]` / `brew audit --strict [桶名]` / `brew lc --cask [桶名]`
