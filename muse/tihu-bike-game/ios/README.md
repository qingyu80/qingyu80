# 醍醐骑自行车 · iOS 版

和 Android 版一样，是一个极简原生壳（SwiftUI + WKWebView）加载单文件网页游戏
`../index.html`，完全离线运行，测试账号同样是 **admin / admin**。

## 为什么这里没有现成的 .ipa

iOS 不像 Android 可以自签名随便装：

- 在真机上安装 App 必须用 Apple 签发的证书签名，证书绑定开发者账号
- 没有 Mac + Xcode（或云端 macOS 构建环境）和你的 Apple ID / 开发者账号，
  任何人给你打包的 IPA 你也装不上，或者装上也打不开
- 所以这里提供的是可直接编译的 iOS 源码工程，签名用你自己的账号完成

## 三种装到 iPhone 上的方式

### 1. 免费 Apple ID 真机调试（最快，适合自己测试）

需要一台 Mac 和 Xcode：

```bash
brew install xcodegen
cd ios && xcodegen generate
open TihuBike.xcodeproj
```

在 Xcode 里选中 target → Signing & Capabilities → Team 选你的 Apple ID，
连上 iPhone 点运行即可。免费账号签名的 App **7 天后过期**，重新运行一次就行。

### 2. TestFlight（适合发给别人测）

需要付费 Apple Developer 账号（99 美元/年）。在 Xcode 里 Archive 后
上传到 App Store Connect，再通过 TestFlight 邀请测试，90 天有效期。

### 3. 不装 App：添加到主屏幕

用 Safari 打开网页版游戏，点分享 →「添加到主屏幕」，
桌面上会出现图标，全屏打开，体验接近 App，不需要任何签名。
缺点是清 Safari 数据会丢最高分和登录状态。

## 目录

- `TihuBike/TihuBikeApp.swift` — App 入口
- `TihuBike/ContentView.swift` — WKWebView 壳
- `project.yml` — XcodeGen 工程描述（Bundle ID `com.qingyu80.tihubike`，版本 1.3.0 / 10300）
