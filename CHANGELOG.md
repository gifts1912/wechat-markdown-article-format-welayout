# Changelog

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
