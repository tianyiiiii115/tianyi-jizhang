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

## Android APK

仓库根目录提供已签名的 [`天逸记账.apk`](./天逸记账.apk)，可直接传到安卓手机安装。

包名：`com.tianyii.jizhang`  
最低 Android：Android 6.0（API 23）

隐私政策源码：[`privacy-policy.html`](./privacy-policy.html)。当前可公开查看的页面：
`https://github.com/tianyiiiii115/tianyi-jizhang/blob/main/privacy-policy.html`

## 商店发布状态

根目录现有 APK 是早期体验包，不应直接提交应用市场：其 target SDK 为 23，且源码中的隐私告知尚未打入该包。需要按 AppGallery Connect 当前要求重新构建、检查兼容性并签名。体验包的签名私钥没有保留；首次正式上架时请使用新生成的 release keystore，并将 keystore 和密码安全备份，切勿提交到代码仓库。
