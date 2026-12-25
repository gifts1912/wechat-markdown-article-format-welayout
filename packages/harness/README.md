# WeChat Markdown & Article Format · WeLayout (`dsh-wechat-markdown-article-format-welayout`)

WeChat Markdown & Article Format · WeLayout: a WeChat article formatter for Word and Markdown. Convert Word to WeChat or Markdown to WeChat Official Account HTML: inline styles, highlighted code, lists and tables that survive the editor, footnotes and outside links as reference notes, images listed for upload, sidebar preview and one-click copy. Runs on your computer.

**Word drafts go straight to the WeChat layout**, with no Markdown step: open a .docx, preview it in the sidebar, copy it into the WeChat editor.

![A Word draft on the left, the WeChat layout from WeLayout on the right](https://raw.githubusercontent.com/gifts1912/wechat-markdown-article-format-welayout/main/packages/harness/screenshots/00-word-compare-en.png)

To try it: choose “Try Demo” on the welcome strip, then “Open my Word draft” to use your own file. Two of your own articles are free.

Lay out Markdown or Word (.docx) articles for the WeChat Official Account editor inside DeepSeek Harness.

- Every style inlined; lists written as marked paragraphs, code highlighted with non-breaking spaces, quotes as bordered sections, so the WeChat editor keeps them.
- Formulas (LaTeX in Markdown, equations in Word) are typeset as graphics in the text color; `> [!NOTE]` and `::: tip` become callout boxes; Word list numbers appear as Word shows them.
- Outside links become numbered reference notes; local and embedded images become numbered upload placeholders, exported to a folder.
- Right sidebar: phone-width preview of any `.md` / `.docx` in the workspace and a “Copy to WeChat” button that copies the article as HTML.
- The model can call the bundled `welayout format` / `welayout check` commands. Formatting runs on your computer and does not send the article to a model.

Install: `dsh plugin --profile desktop add dsh-wechat-markdown-article-format-welayout` (or `--profile web`), then restart DeepSeek Harness.

Homepage: https://zhiyuanv.com/welayout.html

To open it without a file, click “+” in the right sidebar and pick the **WeLayout** card.
