# CraftHead-26.3 · 合成头颅

**简体中文** | [English](README_en.md)

Minecraft Java `26.3 – 26.4.1` 数据包（非官方）。把目标玩家 ID 写成署名成书的书名，与凋零骷髅头一起丢在地上即可合成对应玩家的头颅。

> 玩法来源：[zhangshenxing/CraftingPlusPlus](https://github.com/zhangshenxing/CraftingPlusPlus) 的 `other_datapacks/CraftHead`（署名 ruhuasiyu，1.14 版，`pack_format: 4`）。本仓库为面向 26.3 – 26.4.1 的重新实现，由 [Pau1am](https://github.com/Pau1am) 维护，非官方，与原作者无隶属关系。

## 功能

- **合成方式**：使用书与笔填写目标玩家 ID 作为**书名（title）**并署名，与凋零骷髅头丢在地上靠在一起（1.5 格内），即可合成带对应 `minecraft:profile` 的玩家头颅。
- **堆叠安全**：一次只消耗 1 个凋零骷髅头与 1 本成书，不会整组吞掉。
- **异常保护**：未填写 `written_book_content.title.raw` 或生成头颅失败（如书名含未转义引号）时不会消耗原料。
- **低开销检测**：每 tick 使用 `if items` 从地面署名成书出发检测，避免对全部掉落物序列化 NBT。
- **合成反馈**：播放铁砧音效与灵魂火粒子，加载时向全体玩家播报绿色提示。

与相关实现的区别：本包读取**书名（title）**且为**地面丢弃合成**；Fabric 模组 [Gu-ZT/CraftingHead](https://github.com/Gu-ZT/CraftingHead) 为铁砧合成且读取**第一页正文**。

## 安装

1. 从 [Releases](../../releases) 下载 `CraftHead-26.3-v*.zip`；
2. 放进存档的 `saves/<世界名>/datapacks/`（服务端为 `<服务端根目录>/world/datapacks/`）；
3. 进入游戏执行 `/reload`，或用 `datapack list` 确认已启用。

启用成功时全体玩家会看到：

```text
[SkullCraft] 已加载：凋零骷髅头 + 署名成书 = 玩家头颅
```

## 兼容性

| 项目 | 值 |
|---|---|
| Minecraft Java | `26.3 – 26.4.1`（实测 26.3 与 26.4.1 独立测试服） |
| 数据包格式 | `min_format: 121`、`max_format: 129` |
| 命名空间 | `skullcraft` |
| 依赖 | 无 |

## 注意

- 必须使用**署名成书**（`minecraft:written_book`），未署名的书与笔不会触发。
- `pack.mcmeta` 已兼容 26.3 与 26.4.1；更早的 1.14 原版 NBT 写法无兼容层。
- 变更记录见 [CHANGELOG.md](CHANGELOG.md)（完整历史见 [GitHub Releases](../../releases)）。

## 许可与致谢

[`datapack/`](datapack) 下的全部实现文件以 [MIT](LICENSE) 许可证发布（zip 内已附带 `LICENSE`）。

- 玩法与创意源自 ruhuasiyu 的 `CraftHead`（上游仓库未声明开源许可证）。
- 本仓库函数为面向 26.3 – 26.4.1 的重新实现，未复用上游 1.14 代码。
- 若原作者希望撤下、改名或接管本仓库，请联系维护者处理。
