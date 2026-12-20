# Splash 简体中文汉化包（1.8.1）

为 [Inco AI 的 Splash](https://github.com/incoai/splash) 提供简体中文桌面界面和网页版对话。非官方社区补丁，仅适用于 **Splash 1.8.1（构建号 1725）**。

[下载汉化包 ZIP](https://github.com/wangyunchao01-hub/splash-zh-cn/archive/refs/heads/main.zip) · [下载官方 Splash 1.8.1](https://github.com/incoai/splash/releases/tag/1.8.1) · [反馈问题](https://github.com/wangyunchao01-hub/splash-zh-cn/issues)

## 安装

需要能运行原版 Splash 的 Apple 芯片 Mac、macOS 26.4 或更高版本、Git 和支持该系统 SDK 的 Xcode。安装时需要联网下载官方源码和 Swift 依赖。压缩包不含应用程序、模型权重或用户数据。

1. 将官方 1.8.1 版放在 `/Applications/Splash.app`。确认原版能正常打开。
2. 下载并解压汉化包。打开“终端”，输入 `bash `（末尾有空格），把 `1.8.1` 目录中的 **install.sh** 拖进终端，按回车。请保持补丁文件与 install.sh 同目录。
3. 看到“已安装到”后，等待现有推理、下载和终端任务结束。用 **⌘Q** 退出原版，这会暂时停止本地 API。
4. 在访达中按 **⇧⌘G**，输入 `~/Applications`，打开 **Splash 中文.app**。确认模型运行后再访问网页版。默认地址为 [http://127.0.0.1:8000](http://127.0.0.1:8000)，已打开的页面请刷新。

也可以从终端安装。

```bash
git clone https://github.com/wangyunchao01-hub/splash-zh-cn.git
cd splash-zh-cn
bash 1.8.1/install.sh
```

原版不在默认位置时，可以按顺序指定原版路径和输出目录。

```bash
bash 1.8.1/install.sh "$HOME/Applications/Splash.app" "$HOME/Applications"
```

## 翻译范围

| 界面 | 已翻译内容 |
| --- | --- |
| 服务与模型 | 运行概况、请求状态、模型下载、导入、切换与删除提示 |
| 启动选项 | 上下文、内存、SSD 缓存、能耗、推理、网络、API 和采样参数 |
| 桌面对话 | 历史记录、搜索、附件、思考深度、复制和重新提问 |
| 网页版 | 侧边栏、输入框、附件、思考选项和常见错误提示 |

模型名、命令行参数、API 字段和发给模型的提示词保留原文。终端日志、底层错误和第三方组件可能仍显示英文。汉化不会改变模型回答所用的语言。

## 安装方式与回退

脚本核对原版签名、构建号、补丁 SHA-256 和[官方源码提交](https://github.com/incoai/splash/tree/2589261feaeb32d6b50e64ae95ca90ea1c9f4e4d)，按上游锁定的依赖编译桌面端，用原版运行环境生成独立副本并在本机签名。中文副本没有官方开发者签名。脚本无需 sudo，不会退出原版、自动启动模型或覆盖同名应用。

- 两个版本共用模型、对话记录和设置，同一时间只运行一个版本。若打开后仍显示英文，请先完全退出原版，再从个人“应用程序”文件夹启动中文版。
- 如果提示已有同名副本，请先移走旧副本或另选输出目录。遇到版本或签名不匹配，请核对官方安装包。
- 官方更新可能覆盖汉化。更新前请确认是否已有匹配补丁，其他版本未经验证。
- 要恢复英文版，请退出中文版并打开原版。卸载时只需移走 `Splash 中文.app`，请保留共用的数据目录。

## 校验与许可

补丁文件 `Splash-1.8.1-zh-Hans.patch` 的 SHA-256 为

```text
05570c56da2edfa0dedab2cede10c105683d8d76dbdf3c3bc4269443e7de5e08
```

本项目采用 [Apache License 2.0](../LICENSE)。原项目及修改说明见 [NOTICE](../NOTICE)。反馈问题时，请附上 Splash、macOS、Xcode 版本和错误信息，并隐去密钥、个人路径与对话内容。
