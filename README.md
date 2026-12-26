# PeachAdBlock 🍑 Safari 去广告

iOS Safari Content Blocker，拦截常见广告域名、隐藏网页广告元素。轻量、无追踪、不联网收集数据。

## 功能
- 拦截 Google Ads / DoubleClick、百度联盟、腾讯广告、字节穿山甲等常见广告域名
- 隐藏 `.ad`、`.ads`、横幅、弹窗、悬浮广告等元素
- 规则在 `PeachAdBlockExtension/blockerList.json`，可自行增删（上限 15 万条）

## 安装步骤（需要 Mac + Xcode）
1. 用 Xcode 新建 iOS App 项目，名称 `PeachAdBlock`，Bundle ID 如 `com.cameron.peachadblock`
2. File → New → Target → Content Blocker Extension，名称 `PeachAdBlockExtension`
3. 把本仓库 `PeachAdBlock/` 里的 Swift 文件替换进 App target
4. 把 `PeachAdBlockExtension/` 里的 `ContentBlockerRequestHandler.swift` 和 `blockerList.json` 替换进 Extension target（确保 blockerList.json 勾选 Target Membership）
5. 选中你的 iPhone，Run
6. iPhone 上：设置 → Safari 浏览器 → 扩展 → 打开 PeachAdBlock
7. 打开 Safari 测试，广告应被拦截/隐藏

> 也可用 XcodeGen：`brew install xcodegen && xcodegen generate`，按 `project.yml` 生成项目。

## 更新规则
改完 `blockerList.json` 后重新 Run App，再在 Safari 扩展里关开一次即可生效。

## 说明
- Content Blocker 只能拦 Safari 网页广告，拦不了 App 内广告和视频贴片（那需要 DNS/VPN 方案）
- 规则为通用规则，个别网站误拦时删掉对应条目即可
