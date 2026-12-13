# WeChat Markdown & Article Format · WeLayout

WeChat markdown and article format: turn Markdown or Word into WeChat Official Account HTML with inline styles, lists and code the editor keeps, links as notes and a check for stripped markup. Preview, then copy in one click.

## MCP configuration

```json
{
  "mcpServers": {
    "welayout": {
      "command": "npx",
      "args": ["-y", "wechat-markdown-article-format-welayout-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
