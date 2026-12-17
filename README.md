# WeChat Markdown & Article Format · WeLayout

WeChat markdown and article format: turn Markdown or Word into WeChat Official Account HTML with inline styles, lists and code the editor keeps, links as notes and a check for stripped markup. Preview, then copy in one click.

## Features

- Convert Markdown or Word (.docx) into WeChat-ready HTML with every style inlined
- Write code highlighting, quotes and lists in forms the WeChat editor keeps, so pasting changes less
- Preview in a side panel and check for markup the WeChat editor strips
- Copy the formatted article to the clipboard as HTML in one click
- Turn outside links into reference notes and list local images to upload by hand
- Formatting runs on your computer; this step uses no AI model

# WeLayout：公众号排版

> 把 Markdown 或 Word（.docx）稿排成能直接粘进微信公众号编辑器的 HTML：样式全部内联，列表、引用、代码改用编辑器会保留的写法，
> 外链转成文末参考链接，本机图片列成待上传清单；粘贴前先按公众号的过滤规则检查一遍。排版是确定的本机计算，不经过模型。

## 解决什么问题

在 Markdown 或 Word 里写好的文章粘进公众号编辑器，常见的走样有：`<ul>/<li>` 被改写后列表缩进和符号乱掉，行内 `<code>` 被当成块级元素
断行，没有属性的 `<span>` 被删，`class`/`id`/`<style>` 全部丢掉，代码块的空格被吞，外链点不开，本机图片变成裂图。WeLayout 在生成时
就避开这些写法：

| 元素 | 写成什么 |
| --- | --- |
| 列表 | 带悬挂缩进的段落 + 符号（• ◦ ▪ / 1. a. i. 一、），嵌套按层级缩进，任务列表 ☐ ☑ |
| 引用 | `section` + 左边框（不用 `blockquote`，公众号会再画一条自己的灰条） |
| 代码块 | `pre[data-ignore-width] > code`，highlight.js 着色写成内联颜色，空格 → `&nbsp;`、换行 → `<br>` |
| 行内代码 | 带样式的 `span` |
| 表格 | 外包一层可横向滚动的 `section[data-ignore-width]`，单元格里的词和数字不拆行（列多时横向滚动），短行补齐，保留对齐和横向合并 |
| 链接 | 公众号文章链接保留；其余带文字的链接转成“文字[n]”+ 文末参考链接（可改为保留）。正文里直接写出的网址（没有另配文字）原样留作文字、不再重复列进文末 |
| 图片 | 网络图原样；本机图和 Word 内嵌图在粘贴版里是“【图N】请在这里上传”的占位，预览里照常显示，并导出到 `<稿件>.wechat-images/NN-名字` |

Word 稿直接读 OOXML：标题样式（含“标题 1”和大纲级别；用了“标题”样式时它作文章标题，“标题 1”起的章节各降一级）、列表编号（含字母、罗马、中文编号和续编号）、引用和代码样式、等宽字体、
超链接和 HYPERLINK 域、脚注尾注、修订（保留插入、丢掉删除）、合并单元格。公式按纯文字输出，文本框、图表、嵌入对象会跳过并提醒。

## 用法

| 入口 | 怎么用 |
| --- | --- |
| 命令行 | `welayout format 稿件.md [--out x.html] [--accent "#07c160"] [--font-size 15] [--links keep] [--local-images embed] [--no-write] [--json]`；`welayout check x.html [--json]`（有错误时退出码 1） |
| MCP 工具 | `welayout_format_article`（默认只回摘要，`includeHtml` 才带全文）、`welayout_check_html`、`welayout_open_preview` |
| 本机页面 | 粘贴 Markdown 或打开 .md/.docx → 预览 → “复制到公众号”（写入 `text/html` 剪贴板项）或下载 .html；`?demo=1` 打开示例。没有 Pro 时可以免费排 5 篇自己的稿件，无需登录，同一篇两小时内反复排、检查、复制、下载都算同一次，内置示例不计次。用完后排新的稿件需要 Pro，内置示例仍能看到预览和检查结果 |
| DeepSeek Harness | 技能 `welayout`（调用随包命令行）、右侧栏标签页（在稿件上打开即自动排版）、`/welayout` 指令 |

写出文件后会回读核对：文件内容、正文与结果一致、规则检查无错误、导出图片大小一致。

## 目录

| 部分 | 文件 |
| --- | --- |
| 排版核心 | `src/core/`：`markdown.ts`（markdown-it → 中间结构）、`docx.ts` + `zip.ts` + `xml.ts`（Word → 中间结构）、`render.ts` + `theme.ts` + `highlight.ts`（中间结构 → 公众号 HTML）、`check.ts`（公众号规则检查）、`images.ts`、`index.ts`（`convert`） |
| 读写文件 | `src/work.ts`：读稿件、写 .wechat.html 和图片、回读核对、Pro 门禁 |
| 宿主入口 | `src/cli.ts`、`src/mcp.ts`、`src/server.ts` + `web/`、`packages/harness/`（DeepSeek Harness 插件） |
| 账号、安装、发布 | `src/account.ts`、`src/install.ts`、`release.config.mjs`、`plugin.json`，全部来自云帆共享包 |
| 测试 | `test/`：样例稿件由 `test/fixtures.ts` 现场生成（虚构内容）；`test/platform/` 是真宿主、真模型用例 |

依赖：markdown-it 15.0.3（MIT）、highlight.js 11.12.0（BSD-3-Clause）；随包的第三方许可证在 `dist/bin/THIRD_PARTY_NOTICES.txt`。
设计取舍、竞品和资料来源见 [`brief.md`](brief.md)。

## 命令

```sh
npm install
npm run build          # 宿主清单 → 打包程序、页面和 DeepSeek Harness 插件 → 组装各宿主的包（dist/）
npm run check          # 类型检查 + 全部测试 + 宿主清单核对 + 产物核对
node scripts/pack-harness.mjs   # 把 DeepSeek Harness 插件打成 dist/release/*.tgz（统一测试平台安装用）
```

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-wechat-markdown-article-format-welayout
```

### Claude Code, Codex and Cursor

```bash
npx -y wechat-markdown-article-format-welayout-mcp@latest install
```

The same program also runs as `welayout mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/welayout.html

```bash
welayout --help
```
