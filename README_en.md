# CraftHead-26.3 · Craft Heads

[简体中文](README.md) | **English**

Minecraft Java `26.3 – 26.4.1` datapack (unofficial). Set a written book's title to a player's name, drop it next to a wither skeleton skull, and get that player's head.

> Gameplay origin: `other_datapacks/CraftHead` in [zhangshenxing/CraftingPlusPlus](https://github.com/zhangshenxing/CraftingPlusPlus) (credited to ruhuasiyu, 1.14, `pack_format: 4`). This repository is a clean reimplementation for 26.3 – 26.4.1 maintained by [Pau1am](https://github.com/Pau1am). Unofficial and not affiliated with the original author.

## Features

- **Crafting**: sign a book and quill with the target player ID as its **title**, drop it within 1.5 blocks of a wither skeleton skull, and obtain a `minecraft:player_head` with `minecraft:profile`.
- **Stack-safe consumption**: consumes only 1 skull and 1 written book per craft instead of clearing entire stacks.
- **Failure guard**: books without `written_book_content.title.raw` or titles that cause summon failure (such as unescaped quotes) do not consume ingredients.
- **Low overhead**: scans from dropped written books with `if items`, avoiding full NBT serialization across all dropped items.
- **Feedback**: plays anvil sound and soul fire flame particles on craft, plus a green load message on `/reload`.

Difference from related projects: this pack reads the book **title** and crafts by **dropping items on the ground**; the Fabric mod [Gu-ZT/CraftingHead](https://github.com/Gu-ZT/CraftingHead) uses an anvil and reads the **first page body**.

## Installation

1. Download `CraftHead-26.3-v*.zip` from [Releases](../../releases);
2. Place it in `saves/<world>/datapacks/` (or `<server root>/world/datapacks/`);
3. Run `/reload` or confirm with `datapack list`.

When enabled, all players see:

```text
[SkullCraft] 已加载：凋零骷髅头 + 署名成书 = 玩家头颅
```

## Compatibility

| Item | Value |
|---|---|
| Minecraft Java | `26.3 – 26.4.1` (tested on standalone 26.3 and 26.4.1 servers) |
| Data pack format | `min_format: 121`, `max_format: 129` |
| Namespace | `skullcraft` |
| Dependencies | None |

## Notes

- Requires a **written book** (`minecraft:written_book`); unsigned book and quill items do not trigger crafting.
- No compatibility with 1.14 NBT paths.
- See [CHANGELOG.md](CHANGELOG.md) for the latest release notes and [GitHub Releases](../../releases) for full history.

## License & Credits

All implementation files under [`datapack/`](datapack) are released under the [MIT License](LICENSE) (included inside the zip).

- Concept and gameplay originate from `CraftHead` by ruhuasiyu (upstream declares no open-source license).
- The functions here are reimplemented for 26.3 – 26.4.1 with no code reused from the 1.14 original.
- If the original author requests removal, renaming, or takeover, contact the maintainer.
