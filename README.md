# Apptrace Flutter Plugin

Apptrace 是一个移动应用推广追踪平台，支持免填写邀请码、安装渠道归因和推广效果统计，也可通过推广链接唤醒 App 并传递业务参数。[访问 Apptrace 官网](https://www.apptrace.cn/)

通过 Apptrace SDK 获取安装参数，并接收应用被推广链接唤醒时的回调。

## 安装

在你的 Flutter 应用目录执行：

    flutter pub add apptrace_flutter_plugin

| 项目 | 2.0.0 要求 |
| --- | --- |
| Flutter / Dart | Flutter 3.41+、Dart 3.11+ |
| Android | API 23+，依赖 Apptrace Android SDK 1.2.1 |
| iOS | iOS 13+，内置依赖为 Apptrace iOS SDK 1.2.1 |

iOS 优先使用 Swift Package Manager。Flutter 3.44 起默认启用 Swift Package Manager，现有 CocoaPods 项目可继续通过插件自带的 Podspec 集成。两种方式均使用随插件分发的同一份 XCFramework。

从旧版升级时，移除应用中单独声明的旧版 ApptraceSDK 依赖，再重新解析插件依赖。

应用配置和 Dart API 见 [Flutter 接入文档](https://www.apptrace.cn/docs/integration/flutter)。想先运行 Demo，请查看 [示例运行指南](example/README.md)。
