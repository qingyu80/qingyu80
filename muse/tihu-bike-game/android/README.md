# 醍醐骑自行车 · Android 版

把单文件网页游戏打包成一个可安装的 APK：原生壳是一个极简 WebView，
游戏本体就是上一级目录的 `index.html`，构建时复制进 `assets/`。
不申请网络权限，完全离线运行；最高分通过 WebView 的 DOM Storage 保存。

- 包名：`com.qingyu80.tihubike`
- 最低系统：Android 7.0（API 24），目标系统 Android 14（API 34）
- 当前版本：v1.3.0（versionCode 10300）

## 安装

APK 使用自签名证书（不是应用商店签名），安装时 Android 会提示
「未知来源 / 未经 Play 保护机制验证」，选择「仍然安装」即可。
后续版本必须用同一把签名钥匙签名，才能覆盖升级、保留最高分。

## 自己构建

需要 JDK 17 和 Android SDK（`platforms;android-34`、`build-tools;34.0.0`），
不需要 Gradle：

```bash
export ANDROID_SDK=$HOME/Android/Sdk
export KEYSTORE=/path/to/your.keystore   # 签名钥匙，千万不要提交到仓库
export KEY_ALIAS=tihu
export KEYSTORE_PASS='******'            # 密码只通过环境变量传入
./build_apk.sh                           # 产物: ./tihu-bike-game.apk（已签名并验证）
```

生成一把自己的签名钥匙（只需一次，务必备份好，丢了就无法覆盖升级）：

```bash
keytool -genkeypair -v -keystore tihu-release.keystore -alias tihu \
  -keyalg RSA -keysize 2048 -validity 10000
```

## 目录

- `app/src/main/java/com/qingyu80/tihubike/MainActivity.java` — WebView 壳
- `app/src/main/AndroidManifest.xml` — 包名、版本号、权限（无网络权限）
- `make_icon.py` — 生成各分辨率启动图标
- `build_apk.sh` — 编译、打包、对齐、签名、验证一条龙
