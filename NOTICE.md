# 第三方声明 / Third-party notices

| 组件 | 用途 | 许可证 / 归属 |
|---|---|---|
| Minecraft Dungeons | 本仓库所修改启动器所加载的游戏 | © Mojang Studios / Microsoft，闭源，**不在本仓库** |
| nx2arm | 安卓端 Switch 兼容运行时（游戏主模块由其加载） | 上游项目 [zFitness/nx2arm](https://github.com/zFitness/nx2arm)，**GPL-3.0**，**不在本仓库**（本仓库不分发其二进制） |
| Turnip / Mesa | 内置 Vulkan 驱动（`assets/drivers/Turnip_Gen8_V39/libvulkan_freedreno.so`） | **开源，MIT**（Turnip / Mesa 项目）。实际版本 **Turnip v26.3.0-20261004-A8xx**（面向 Adreno 8xx），取自 `Turnip-v26.3.0-20261004-A8xx.zip`；目录名 `Turnip_Gen8_V39` 是历史遗留，与内容版本不符，仅作路径用，不影响运行 |
| adrenotools | 驱动加载库 | 上游开源，**不在本仓库**；随底包提供 |
| baksmali / smali | dex 反汇编与汇编工具 | BSD-3-Clause，仅作构建工具，不参与分发 |

本仓库只包含壳子层的 Java / smali 修改与构建脚本。
