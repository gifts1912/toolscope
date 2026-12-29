# MCP Configuration Audit · ToolScope

MCP Configuration Audit — Compare tool declarations across local configurations. Explain missing evidence and version mismatches without running commands. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Try it in DeepSeek Harness

Compare the working and failing configurations. Check the preset and version, then verify visibility in the original host.

[See the walkthrough](https://www.zhiyuanv.com/en/deepseek-harness-toolscope-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=toolscope)

对比正常和异常环境的两份配置，检查当前预设及版本差异。处理后回到原宿主确认工具是否出现。

[操作教程](https://www.zhiyuanv.com/deepseek-harness-toolscope-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=toolscope)

## Install

```bash
dsh plugin --profile web add dsh-toolscope
```

Use DeepSeek Harness 0.4.0-rc.1. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-toolscope@0.1.2
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-toolscope@0.1.2
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/toolscope/releases/download/v0.1.2/dsh-toolscope-0.1.2.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-toolscope-0.1.2.tgz
```

![ToolScope demo](assets/demo-toolscope-en.gif)

## Features

- Compare tool declarations across local configurations
- Explain missing evidence and version mismatches without running commands
- Process files locally without uploading source data

## Example

Open a local workspace in Harness. Click Try Demo in the welcome area to explore the sample in the right panel. For your own work, open the plugin from the document preview toolbar. Use paths relative to the open workspace and review any confirmation in the panel before allowing a write.

Opening More tools requests and caches a list from ZhiyuanV as needed. It sends the plugin name, version, language, host, OS and display settings. Workspace paths, files and conversations stay out of this request.

## Uninstall

Close the running profile before removing the package. Use the same profile you chose when installing.

```bash
dsh plugin --profile web remove dsh-toolscope
```

## 中文安装

MCP 工具配置诊断 · ToolScope 适用于 DeepSeek Harness 0.4.0-rc.1。网页端和桌面端的插件分别安装。请先关闭对应的应用，按上方步骤安装，重启后点击「体验示例」。可在工作台右上角打开「更多工具」查看产品目录。

## ToolScope · MCP 工具配置诊断

MCP 工具配置诊断：对比不同配置中的工具声明，解释可见性证据与版本差异。只读配置，不启动外部工具，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　snapshot → explain → compare

### 配置诊断

输入项目目录 `.` 和 `[".mcp.json","tools.yml"]`。静态模式读取顶层 `mcpServers`、`skills`、`plugins`，例如 `{"mcpServers":{"demo":{"version":"1.0.0","range":"^2.0.0"}}}`。支持配置中的插件数组，不运行命令。

在本机 Harness 可选择 registry 模式查看宿主允许列出的技能和 MCP 管理器记录。当前会话实际可调用性仍需人工核对。两个快照可直接比较，导出基线仅保留类别、匿名别名、范围和作用域。

## Distribution

The prebuilt Harness plugin is in [packages/harness](packages/harness). See [license terms](packages/harness/LICENSE.md). This independent plugin is published by Zhiyuan Vision.

## Local MCP and CLI

Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y toolscope-mcp@0.1.2 describe
npx -y toolscope-mcp@0.1.2 serve --open
```

Use `npx -y toolscope-mcp@0.1.2 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y toolscope-mcp@0.1.2 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.

## 本机使用

在自己的测试工作区中运行，先试用内置示例。需要实时会话的功能只能在支持的 Harness 宿主内使用，独立模式仅处理已提供的本地资料或离线记录。确认写入前请核对范围和目标目录。不要将凭据、私人会话或原始名单粘贴到外部服务。遇到问题时请在 [Issues](https://github.com/gifts1912/toolscope/issues) 提供版本、复现步骤与脱敏示例。

![ToolScope 中文示例](assets/demo-toolscope-zh.gif)

## DeepSeek Harness

[MCP 工具找不到，怎样排查版本冲突？](https://www.zhiyuanv.com/deepseek-harness-toolscope-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=toolscope) · [智能体运维](https://www.zhiyuanv.com/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=toolscope)

点击「体验示例」，展开版本要求、可见性与可调用性。 实际版本 1.0.0 不满足 ^2.0.0。示例中可见性、可调用性都为未知。

[Why is an MCP tool missing?](https://www.zhiyuanv.com/en/deepseek-harness-toolscope-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=toolscope) · [Agent operations](https://www.zhiyuanv.com/en/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=toolscope)

Run the example and inspect the version, visibility and callability fields. Version 1.0.0 falls outside ^2.0.0. Visibility and callability remain unknown.

[More local tools by Zhiyuan Vision](https://www.zhiyuanv.com/software.html?utm_source=github_crosspromo)
