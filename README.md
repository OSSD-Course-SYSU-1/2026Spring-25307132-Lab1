大家好，今天，我将基于我的上一个项目《待办清单》开发《待办清单2.0》，我将对其修复了已知的bug、功能上进行的改进、美化了页面、添加了中英文配置以及其他更具规范性操作等等，开源代码我也会放到下面，同时我在代码总添加了更多注释，希望对初学者有所帮助。

# 介绍

本应用基于Stage模型下的UIAbility进行开发，是一款名为《待办清单》的任务管理应用。其界面设计简洁明了，让您能够轻松地组织和管理各项任务。无论是处理工作项目、家庭琐事还是个人目标，本应用都能满足您的需求，让您能够轻松追踪任务并保持高效的工作状态。

# 环境搭建

我们首先需要完成HarmonyOS开发环境搭建，可参照如下步骤进行。

## 软件要求

• [DevEco Studio](https://developer.harmonyos.com/cn/develop/deveco-studio#download)版本：DevEco Studio 3.1 Release。
• [HarmonyOS SDK](https://developer.harmonyos.com/cn/develop/harmonyos-sdk)版本：API version 9。

## 硬件要求

• 设备类型：华为手机或运行在DevEco Studio上的华为手机设备模拟器。
• HarmonyOS系统：3.1.0 Developer Release。

## 环境搭建

1. 安装DevEco Studio，详情请参考[下载和安装软件](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/software_install-0000001053582415-V3?catalogVersion=V3)。
2. 设置DevEco Studio开发环境，DevEco Studio开发环境需要依赖于网络环境，需要连接上网络才能确保工具的正常使用，可以根据如下两种情况来配置开发环境：
   • 如果可以直接访问Internet，只需进行[下载HarmonyOS SDK](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/environment_config-0000001052902427-V3?catalogVersion=V3#section551917522319)操作。
   • 如果网络不能直接访问Internet，需要通过代理服务器才可以访问，请参考[配置开发环境](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/environment_config-0000001052902427-V3?catalogVersion=V3#section11105193853519)。
3. 开发者可以参考以下链接，完成设备调试的相关配置：
   • [使用真机进行调试](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/ide_debug_device-0000001053822404-V3?catalogVersion=V3)
   • [使用模拟器进行调试](https://developer.harmonyos.com/cn/docs/documentation/doc-guides-V3/ide_debug_emulator-0000001115721921-V3?catalogVersion=V3)

# 项目结构

<img src="https://dl-harmonyos.51cto.com/images/202312/27b0d2464808b7b9f8d541c4805ce93ef36eb2.png?x-oss-process=image/resize,w_754,h_1203" alt="PixPin_20231226_104900.png" style="zoom:50%;" />

# 项目展示

《待办清单》APP展示
<img src="https://dl-harmonyos.51cto.com/images/202312/94c1a7670a457b2cbc84038b43bfc6b0c3d4bd.gif" alt="PixPin_20231226_143409.gif" style="zoom: 50%;" />

# 项目截图

![111.png](https://dl-harmonyos.51cto.com/images/202312/16f976192231b866e6836646a571ef3aa9de8d.png?x-oss-process=image/resize,w_820,h_994)

![112.png](https://dl-harmonyos.51cto.com/images/202312/41a07459278e0f416136271ba99aa514484f24.png?x-oss-process=image/resize,w_820,h_996)

![113.png](https://dl-harmonyos.51cto.com/images/202312/c8ce17f04c604dcacf4180bce44ed010542856.png?x-oss-process=image/resize,w_820,h_996)

![114.png](https://dl-harmonyos.51cto.com/images/202312/73132bc7705876401f508671a5c437e94fb78a.png?x-oss-process=image/resize,w_820,h_996)

至此，我们对《待办清单》APP的所有功能进行了详细展示。接下来，我们将进入源代码解析环节，深入了解其内部实现。让我们一起探索这个任务管理应用的核心部分，看看它是如何工作的。

# 总结

随着鸿蒙系统的日益普及，开发一款高效、实用的待办清单APP变得至关重要。本项目将详细介绍《待办清单2.0》鸿蒙APP的开发过程，从需求分析、UI设计、业务逻辑到本地存储等方面进行阐述，旨在帮助开发者更好地理解和应用鸿蒙系统的开发框架。

# 项目源码

https://gitee.com/bananana-ice/harmonyos-todolist.git

#  捐助

ToDoList是一个免费开源的项目，它目前所有功能都不依赖于网络。它的开发也需要投入大量精力， 如果您愿意赞助该项目或为我买一杯咖啡，那将会是对本项目最好的支持！

<img src="C:\Users\Liu\Desktop\PixPin_2024-03-20_14-57-25.png" alt="PixPin_2024-03-20_14-57-25" style="zoom: 25%;" />

<img src="C:\Users\Liu\Desktop\PixPin_2024-03-20_14-55-49.png" alt="PixPin_2024-03-20_14-55-49" style="zoom:20%;" />