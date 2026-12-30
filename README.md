# WeChat Markdown & Article Format · WeLayout

WeChat Markdown & Article Format · WeLayout: a WeChat article formatter for Word and Markdown. Convert Word to WeChat or Markdown to WeChat Official Account HTML: inline styles, highlighted code, lists and tables that survive the editor, footnotes and outside links as reference notes, images listed for upload, sidebar preview and one-click copy. Runs on your computer.

公众号排版与Markdown转公众号 · WeLayout：微信公众号排版插件。Word稿（docx）和 Markdown 一键排版成公众号格式，发公众号不用再手动调：Word转公众号、微信排版、推文排版，代码高亮、代码块、列表、表格在公众号编辑器里不易走样，脚注和外链转文末参考链接，列出要上传的图片，右侧栏预览后一键复制；公众号排版工具在本机处理，文章不经过模型。

![WeLayout Live UI Demo](https://www.zhiyuanv.com/gifs/demo-welayout-en.gif)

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
| 公式 | 内联 SVG，颜色跟着正文（深色模式下也看得清），粘进公众号不靠网页字体 |
| 提示块 | 带颜色和标题的 `section` |
| 链接 | 公众号文章链接保留；其余带文字的链接转成“文字[n]”+ 文末参考链接（可改为保留）。正文里直接写出的网址（没有另配文字）原样留作文字、不再重复列进文末 |
| 图片 | 网络图原样；本机图和 Word 内嵌图在粘贴版里是“【图N】请在这里上传”的占位，预览里照常显示，并导出到 `<稿件>.wechat-images/NN-名字` |

Word 稿直接读 OOXML：标题样式（含“标题 1”和大纲级别；用了“标题”样式时它作文章标题，“标题 1”起的章节各降一级）、列表编号（含字母、罗马、中文编号和续编号）、引用和代码样式、等宽字体、
超链接和 HYPERLINK 域、脚注尾注、修订（保留插入、丢掉删除，含删掉的表格行）、横向和纵向合并的单元格、文本框里的文字（接在所在段落后面）、复选框（☑ ☐）、Wingdings 等符号字体里的符号、上标下标。
“严格 Open XML”格式和 WPS、别的程序另存的 .docx 同样能读。编号照 Word 里显示的写（“（一）”“第三条”“1.1”“①”），自动编号的标题也带上号；下划线、突出显示、居中、单元格对齐、注音保留。
公式（Word 自带的公式编辑器）排成图形，并提醒对照原稿核对；图表、SmartArt 和没有预览图的嵌入对象会跳过并提醒。

Markdown 稿支持脚注（`[^1]`，排成上标和文末“注释”）、公式（`$…$`、`$$…$$`、`\(…\)`、`\[…\]`）、提示块（`> [!NOTE]`、`::: tip`）、`==高亮==`、`++下划线++`、上下标（`H~2~O`、`x^2^`）、定义列表、`:smile:` 表情、
稿件里的 HTML（居中、图片宽度、上下标、表格、折叠块等按意思排，标签属性不带进去；脚本、视频跳过并提醒）和开头的 YAML front matter（title、author、digest/summary/description）。

## 用法

| 入口 | 怎么用 |
| --- | --- |
| 命令行 | `welayout format 稿件.md [--out x.html] [--accent "#07c160"] [--font-size 15] [--links keep] [--local-images embed] [--no-write] [--json]`；`welayout check x.html [--json]`（有错误时退出码 1） |
| MCP 工具 | `welayout_format_article`（默认只回摘要，`includeHtml` 才带全文）、`welayout_check_html`、`welayout_open_preview` |
| 本机页面 | 粘贴 Markdown 或打开 .md/.docx → 预览 → “复制到公众号”（写入 `text/html` 剪贴板项）或下载 .html；`?demo=1` 打开示例。没有 Pro 时可以免费排 2 篇自己的稿件，无需登录，同一篇两小时内反复排、检查、复制、下载都算同一次，内置示例不计次。用完后排新的稿件需要 Pro，内置示例仍能看到预览和检查结果 |
| DeepSeek Harness | 技能 `welayout`（调用随包命令行）、右侧栏标签页（在稿件上打开即自动排版）、`/welayout` 指令 |

写出文件后会回读核对：文件内容、正文与结果一致、规则检查无错误、导出图片大小一致。

## 目录

| 部分 | 文件 |
| --- | --- |
| 排版核心 | `src/core/`：`markdown.ts` + `markdown-syntax.ts` + `html.ts`（markdown-it → 中间结构）、`docx.ts` + `omml.ts` + `zip.ts` + `xml.ts`（Word → 中间结构）、`render.ts` + `theme.ts` + `highlight.ts` + `math.ts`（中间结构 → 公众号 HTML）、`check.ts`（公众号规则检查）、`images.ts`、`index.ts`（`convert`） |
| 读写文件 | `src/work.ts`：读稿件、写 .wechat.html 和图片、回读核对、Pro 门禁 |
| 宿主入口 | `src/cli.ts`、`src/mcp.ts`、`src/server.ts` + `web/`、`packages/harness/`（DeepSeek Harness 插件） |
| 账号、安装、发布 | `src/account.ts`、`src/install.ts`、`release.config.mjs`、`plugin.json`，全部来自云帆共享包 |
| 测试 | `test/`：样例稿件由 `test/fixtures.ts` 现场生成（虚构内容）；`test/platform/` 是真宿主、真模型用例 |

依赖：markdown-it 15.0.3 和 markdown-it-footnote 4.1.0（MIT）、highlight.js 11.12.0（BSD-3-Clause）、fflate 0.8.4（MIT，解压）、saxes 6.0.0（ISC，XML）、yaml 2.9.1（ISC，front matter）、dingbat-to-unicode 1.0.1（BSD-2-Clause，符号字体对照表）、mathjax-full 3.2.2（Apache-2.0，公式）、markdown-it-cjk-friendly 3.0.0（MIT，中文旁边的粗体）、markdown-it-container 4.0.0（MIT，提示块）、markdown-it-sub 2.0.0、markdown-it-sup 2.0.0、markdown-it-deflist 4.0.0、markdown-it-emoji 3.1.0（都是 MIT，上下标、定义列表、表情）、parse5 8.1.1（MIT，稿件里的 HTML）；随包的第三方许可证在 `dist/bin/THIRD_PARTY_NOTICES.txt`。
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

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Humanizer & Chinese Rewrite · PlainTone](https://github.com/gifts1912/ai-humanizer-chinese-rewrite-plaintone)** — 去AI味改写与文章润色 · PlainTone
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid
- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Citation & Reference Checker · CiteProof](https://github.com/gifts1912/citation-reference-checker-citeproof)** — 参考文献核查与虚假引用检查 · CiteProof
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Thesis Defense PPT & Slides · DefenseDeck](https://github.com/gifts1912/thesis-defense-ppt-defensedeck)** — 论文答辩PPT与开题报告PPT · DefenseDeck
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Thesis Format & Word Template · ThesisFit](https://github.com/gifts1912/thesis-format-word-template-thesisfit)** — 毕业论文排版与论文格式调整 · ThesisFit
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Exam Paper Maker & Quiz Builder · ExamPress](https://github.com/gifts1912/exam-paper-quiz-builder-exampress)** — 试卷排版与题库组卷 · ExamPress
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[Content Repurpose & Cross-Post · CrossPost](https://github.com/gifts1912/multi-platform-content-repurpose-crosspost)** — 一稿多发与公众号转小红书 · CrossPost
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Image Viewer & GIF Player · PixPeek](https://github.com/gifts1912/image-photo-viewer-gif-player-psd-raw-pixpeek)** — 图片查看器与动图播放 · PixPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->


![公众号排版·WeLayout 真实界面演示](https://www.zhiyuanv.com/gifs/demo-welayout-zh.gif)
