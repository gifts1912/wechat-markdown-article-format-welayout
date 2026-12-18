# Changelog

## Unreleased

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
