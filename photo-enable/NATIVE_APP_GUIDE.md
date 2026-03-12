# Photo Optimizer Pro - 原生APP打包指南

本指南将帮助你把PWA项目打包成真正的Android/iOS应用。

## 前置要求

### 必需软件
1. **Node.js** (v18+) - https://nodejs.org/
2. **Android Studio** (打包Android) - https://developer.android.com/studio
3. **Xcode** (打包iOS，仅macOS) - App Store下载

### 安装Node.js后验证
```cmd
node -v
npm -v
```

## 快速开始

### 步骤1：安装依赖
双击运行 `install-dependencies.bat` 或手动执行：
```cmd
cd d:\photo-enable
npm install
```

### 步骤2：构建Android应用
双击运行 `build-android.bat` 或手动执行：
```cmd
npx cap add android
npx cap sync
npx cap open android
```

### 步骤3：在Android Studio中打包
1. Android Studio会自动打开
2. 等待Gradle同步完成
3. 菜单: Build → Build Bundle(s) / APK(s) → Build APK(s)
4. APK文件位置: `android/app/build/outputs/apk/debug/app-debug.apk`

## iOS打包（仅macOS）

```bash
npx cap add ios
npx cap sync
npx cap open ios
```

在Xcode中：
1. 选择模拟器或真机
2. 点击运行按钮
3. Product → Archive 打包发布

## 项目结构

```
photo-enable/
├── index.html          # 主应用文件
├── manifest.json       # PWA配置
├── sw.js              # Service Worker
├── package.json       # npm配置
├── capacitor.config.json  # Capacitor配置
├── android/           # Android项目（自动生成）
├── ios/               # iOS项目（自动生成）
└── www/               # Web资源（自动复制）
```

## 常见问题

### Q: npm install很慢？
使用国内镜像：
```cmd
npm config set registry https://registry.npmmirror.com
```

### Q: Android Studio报错？
确保安装了JDK 17：
```cmd
java -version
```

### Q: 如何签名发布版APK？
1. Android Studio: Build → Generate Signed Bundle / APK
2. 创建或选择密钥库
3. 选择release版本

## 发布到应用商店

### Google Play
1. 注册Google Play开发者账号（$25一次性费用）
2. 上传签名的AAB文件
3. 填写应用信息

### App Store
1. 注册Apple开发者账号（$99/年）
2. 使用Xcode上传IPA
3. 在App Store Connect填写信息
