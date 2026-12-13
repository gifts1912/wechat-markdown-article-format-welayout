FROM node:24-alpine

WORKDIR /app

RUN npm install -g wechat-markdown-article-format-welayout-mcp@latest

ENTRYPOINT ["welayout", "mcp"]
