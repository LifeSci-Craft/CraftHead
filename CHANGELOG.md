# CHANGELOG

本文件只保留最新一个版本的条目，完整历史见 [GitHub Releases](https://github.com/LifeSci-Craft/CraftHead/releases)。

## v1.1.0 - 2026-12-30

### 变更

- 兼容范围扩展至 Minecraft Java `26.3 – 26.4.1`（`pack.mcmeta` 更新为 `min_format: 121`、`max_format: 129`）。

### 修复

- 修复堆叠物品整组消失的问题：新增 `consume_one.mcfunction`，每次合成仅扣减 1 个凋零骷髅头与 1 本成书。
- 修复异常书名或缺少 `written_book_content.title.raw` 时可能吞掉原料的问题：拆出 `summon_head.mcfunction` 并记录 `summon` 成功状态，仅在生成成功时播放反馈并扣减原料。
- 移除 `read_book.mcfunction` 的二次宏拼接，消除引号注入风险。

### 性能与优化

- `tick.mcfunction` 改从地面署名成书出发，并使用 `if items` 替代全量 `nbt=` 选择器，减少刷怪塔或地面有大量掉落物时的 NBT 序列化开销。

### 打包与工程

- 从发布包内移除过时的 `CHANGELOG-26.3.md`（保留 `LICENSE` 随包分发）；`README.md` 与 `README_en.md` 同步为通配符下载文件名、新组织链接与 `26.3 – 26.4.1` 兼容信息。

### 验证

- 原版 Minecraft `26.4.1` 独立测试服冷启动零数据包报错/警告，完整通过 5 组用例：单件合成、5 堆叠头颅（剩 4）、2 堆叠成书（剩 1）、无组件成书不吞料、含引号书名不吞料。
- 原版 Minecraft `26.3` 独立测试服回验通过：冷启动零数据包报错/警告，3 堆叠头颅 + 成书正确合成并剩余 2 个头颅。
