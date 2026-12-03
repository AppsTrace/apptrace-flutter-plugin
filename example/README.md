# Apptrace Flutter 示例

示例使用本仓库中的 Flutter 插件，可测试安装参数和链接唤醒。最低要求为 Flutter 3.41、Dart 3.11、Android API 23 和 iOS 13。

## 运行示例

从仓库根目录进入示例并选择设备：

    cd example
    flutter pub get
    flutter devices
    flutter run -d <设备 ID>

在 IDE 中打开包含此 README 的 example 目录。可用 Android 模拟器、Android 真机或 iOS 模拟器确认首页能否启动。iOS 真机还需要在 Xcode 配置应用签名。

## 配置 Apptrace

### Android

1. 在 android/app/src/main/AndroidManifest.xml 中，将 cn.apptrace.APP_KEY 的值 YOUR_APPTRACE_APP_KEY 换成 Apptrace 为测试应用分配的 AppKey。修改后的值仅用于本机测试，提交前请恢复占位符。
2. 测试 Scheme 唤醒时，在同一个文件里将 YOUR_APPTRACE_SCHEME 换成你在 Apptrace 平台配置的 Scheme。
3. 确认 android/app/build.gradle.kts 中的 applicationId 与 Apptrace 平台登记的测试应用包名一致。

### iOS

1. 在 ios/Runner/Info.plist 中，将 cn.apptrace.appKey 的占位值替换为 iOS 测试应用的 AppKey。
2. 测试 Universal Link 唤醒时，在 ios/Runner/Runner.entitlements 中填写 Apptrace 分配的 Associated Domains 域名，并确认 Bundle Identifier 和签名配置匹配平台登记的应用。
3. 修改后的测试 AppKey 和域名仅用于本机，提交前请恢复占位符。

## 验证结果

- 启动后应看到 Apptrace Flutter Plugin Demo 首页及「获取参数」按钮。
- 点击「获取参数」，查看页面显示的 code、msg 和 paramsData。使用 Apptrace 测试链接和登记过的应用配置验证参数内容。
- 用 Apptrace 测试链接打开已安装的示例，检查是否唤醒应用及页面是否显示唤醒回调。完整的安装归因和链接唤醒请在真机验证。

更多配置和接口说明见 [Flutter 接入文档](https://www.apptrace.cn/docs/integration/flutter)。
