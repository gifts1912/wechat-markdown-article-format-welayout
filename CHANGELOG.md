# Changelog

## 0.1.27 — 2026-12-30

恢复推荐卡片展示位置、可见时长及后续使用情况的统计，沿用已选的推荐偏好。

Restore the updated recommendation panel measurements for card position, visible time and follow-up use. Your recommendation settings still apply.

## 0.1.25 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.24 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.23 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.22 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.21 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.20 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.19 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.18 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.17 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.16 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.15 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.14 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.13 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.12 (2026-12-22)

- 2 articles of your own are laid out in full for free; after that Pro is needed.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.11 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- Math: LaTeX formulas in Markdown (`$…$`, `$$…$$`, `\(…\)`, `\[…\]`) and Word equations are typeset as inline graphics the WeChat editor keeps, in the text color. A formula that cannot be read stays as text and is reported.
- Markdown: GitHub alerts (`> [!NOTE]`) and `::: tip` boxes, `==highlight==`, and HTML inside the draft (centered blocks, image width, sub/superscript, tables, collapsible blocks) are laid out instead of showing up as raw markup. Comments are dropped; scripts, videos and the like are skipped and reported.
- Markdown: subscript (`H~2~O`), superscript (`x^2^`), definition lists, `:smile:` emoji names and `++underline++` are laid out; ranges and powers such as `3~5` and `2^10` stay as typed.
- Markdown: bold text that ends in Chinese punctuation (`**注意：**这里`) is bold; it used to show its asterisks.
- Word: list numbers appear as Word shows them ("（一）", "第三条", "1.1", "①"), restart where Word restarts them, and automatically numbered headings keep their number. Bullets inside table cells are kept, and square bullets are laid out as task lists.
- Word: underline, highlight, centered and right-aligned paragraphs, cell alignment, phonetic guides, the anchor part of links and the preview picture of embedded objects are kept. Table rows wrapped in content controls are no longer lost, and files whose main part has an unusual name open.
- "参考链接", "注释" and the picture boxes follow the language of the article: English drafts get "Links", "Notes" and "Image 1".
- Text files saved as GBK (Notepad "ANSI" on Chinese Windows) are read correctly, on the page as well as from the command line.
- 15 more code languages are highlighted, among them properties, protobuf, http, less, scala and groovy.
- Page: copying or downloading while the example is shown lays the example out and copies it in one click; buttons show when they have the keyboard focus and are disabled while a draft is being laid out; the button text is readable in the dark theme; screen readers get the right page language.

## 0.1.10 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.9 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.8 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.1.7 - 2026-12-19

- New plugin description on every store, and on the plugin page.

## 0.1.6 - 2026-12-19

- The example view now offers "Open my Word draft": pick a .docx and see it laid out right away.
- The plugin page in the market now starts with a Word-to-WeChat comparison picture.

## 0.1.5 - 2026-12-19

- DeepSeek Harness: after you copy a formatted article, the panel asks once whether you would star the project on GitHub ("Later" asks one more time after five more copies, then never again).
- Word files from more programs now open: files saved as "Strict Open XML", and files whose XML is written differently from Word's (WPS, exports from other tools).
- Word: text inside text boxes is kept (it used to be dropped), cells merged down a column stay merged, deleted table rows are left out, check boxes show as ☑ ☐, symbols from Wingdings and similar fonts are converted, superscript and subscript are kept, and numbered lists that take their numbering from a style are numbered.
- Markdown: footnotes (`[^1]`) become superscript marks with a "注释" list at the end; front matter is read as YAML, so quoted, multi-line and colon-containing titles work.
- Links inside a footnote are now listed under "参考链接" (they were numbered but missing from the list).
- Tables: short cells such as "85 ms" or "1.2 MB" no longer break across two lines.
- The pasted HTML starts and ends with an empty zero-height paragraph, so the WeChat editor does not merge the first heading or the closing notes into the paragraph the cursor was in.
- Check: in-page links (`href="#..."`) and CSS variables (`var(--...)`) are reported.
- Very long drafts (over a hundred thousand lines without blank lines) are laid out in about a second; they used to take ten minutes, and the MCP server did not answer meanwhile.
- A picture, PDF or archive saved under a .md, .markdown or .txt name is reported as what it is instead of being laid out as text. Text files saved as UTF-16 with a byte-order mark (Notepad "Unicode") are read correctly.
- An empty .docx, or a .docx that is not a Word file, is explained in plain words with what to do next.
- The page shows a failure (cannot format, cannot read the file, free uses used up) in red instead of the same grey as progress text; errors and warnings in the check list are readable in dark mode.
- VS Code: the extension is listed under "Formatters" instead of "Other".
- Reading .docx now uses the open-source fflate (zip), saxes (XML) and dingbat-to-unicode packages instead of our own code; Markdown footnotes use markdown-it-footnote and front matter uses yaml.

## 0.1.4 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.3 (2026-12-17)

- Fixed: the WeLayout panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, WeLayout no longer sends any usage counts.
- Free for your first 5 articles, without sign-in. Everything done on the same article within two hours is one use; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `welayout install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `format` and `check` report extra files instead of ignoring them.

## 0.1.1 (2026-12-14)

- Pro is now a subscription: ¥3.9 / month in mainland China (WeChat Pay) or $19.9 / year elsewhere (card), with a 7-day free trial for new subscribers after signing up; cancel any time. The 7-day trial without an account is gone. Earlier one-time purchases remain valid forever.

- Migrate Official MCP Registry namespace to `com.zhiyuanv/welayout` and mirror public repo on GitLab.

## 0.1.0

- First public release. WeChat markdown and article format: turn Markdown or Word into WeChat Official Account HTML with inline styles, lists and code the editor keeps, links as notes and a check for stripped markup. Preview, then copy in one click.
