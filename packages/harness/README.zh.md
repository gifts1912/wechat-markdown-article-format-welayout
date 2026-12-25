# 公众号排版与Markdown转公众号 · WeLayout（`dsh-wechat-markdown-article-format-welayout`）

公众号排版与Markdown转公众号 · WeLayout：微信公众号排版插件。Word稿（docx）和 Markdown 一键排版成公众号格式，发公众号不用再手动调：Word转公众号、微信排版、推文排版，代码高亮、代码块、列表、表格在公众号编辑器里不易走样，脚注和外链转文末参考链接，列出要上传的图片，右侧栏预览后一键复制；公众号排版工具在本机处理，文章不经过模型。

**Word 稿也能直接排成公众号版式**，不用先转 Markdown：打开 .docx，右侧栏预览，一键复制到公众号后台。

![左边是 Word 原稿，右边是 WeLayout 排出的公众号版式](https://raw.githubusercontent.com/gifts1912/wechat-markdown-article-format-welayout/main/packages/harness/screenshots/00-word-compare-zh.png)

想先试试：装好后点欢迎条上的“体验示例”，再点“打开我的 Word 稿”换成你自己的文件。可以免费排 2 篇自己的稿件。

在 DeepSeek Harness 里把 Markdown 或 Word（.docx）稿排成微信公众号后台可直接粘贴的样式。

- 样式全部内联；列表写成带符号的段落、代码高亮并用不间断空格保住缩进、引用改成带左边框的区块，避开公众号编辑器的改写。
- 公式（Markdown 里的 LaTeX、Word 自带的公式）排成跟着正文变色的图形；`> [!NOTE]`、`::: tip` 排成提示块；Word 的编号照原样写出（“（一）”“1.1”）。
- 外链转成文末参考链接；本机和 Word 内嵌图片在文中留编号占位，并按序号导出到一个文件夹，方便到后台上传。
- 右侧栏：对工作区里的 `.md` / `.docx` 打开手机宽度预览，点“复制到公众号”以 HTML 格式写入剪贴板。
- 模型可以调用随包的 `welayout format` / `welayout check` 命令。排版在本机完成，不把文章发给模型。

安装：`dsh plugin --profile desktop add dsh-wechat-markdown-article-format-welayout`（Web 版用 `--profile web`），然后重启 DeepSeek Harness。

主页：https://zhiyuanv.com/welayout.html

点右侧栏的“+”，再点 **WeLayout** 卡片，不用先打开文件就能进来。
