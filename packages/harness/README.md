# WeChat Markdown & Article Format · WeLayout (`dsh-wechat-markdown-article-format-welayout`)

Lay out Markdown or Word (.docx) articles for the WeChat Official Account editor inside DeepSeek Harness.

- Every style inlined; lists written as marked paragraphs, code highlighted with non-breaking spaces, quotes as bordered sections, so the WeChat editor keeps them.
- Outside links become numbered reference notes; local and embedded images become numbered upload placeholders, exported to a folder.
- Right sidebar: phone-width preview of any `.md` / `.docx` in the workspace and a “Copy to WeChat” button that copies the article as HTML.
- The model can call the bundled `welayout format` / `welayout check` commands. Formatting runs on your computer and does not send the article to a model.

Install: `dsh plugin --profile desktop add dsh-wechat-markdown-article-format-welayout` (or `--profile web`), then restart DeepSeek Harness.

Homepage: https://zhiyuanv.com/welayout.html
