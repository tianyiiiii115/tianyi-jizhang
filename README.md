# 天逸记账

一个纯前端、可离线使用的个人记账 PWA。

## 本地运行

```bash
python3 -m http.server 4173
```

在浏览器中打开 `http://localhost:4173`。

## 功能

- 收支记录、分类筛选和预算管理
- 商品比价与回购清单
- 存钱目标与统计图表
- 主题切换、计算器和天气卡片
- 完整 JSON 备份恢复及 CSV 导出
- 浏览器本地存储与基础离线缓存

## Android

Android wrapper source is in `android/src/`. It serves packaged app assets from a
local HTTPS origin, supports file selection for image/backup import, and builds
with Android SDK 35. The legacy root `天逸记账.apk` is an earlier experience
build; do not submit it to an app store.

Run `bash android/build-release.sh` with Android SDK platform 35, build-tools
35.0.0, JDK 17, and `zip` installed. It creates an **unsigned** APK at
`android/build/aligned.apk`. Sign the APK with a release key using `apksigner`;
keep the keystore and its passwords backed up securely and never commit them.

The GitHub Actions workflow `Build Android APK` produces the same unsigned APK
as a downloadable workflow artifact.

Privacy policy: <https://tianyiiiii115.github.io/tianyi-jizhang/privacy-policy.html>

## Store readiness

The app and privacy disclosure need to describe the exact same release. The
current code was modified with AI assistance; disclose that truthfully wherever
the selected platform or registration form asks. The app-market copyright
certificate, any required security assessment report, developer declarations,
and regulatory filing must be obtained or completed through their respective
official processes; this repository does not contain substitutes for them.
