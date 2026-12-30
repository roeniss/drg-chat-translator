# DRG Chat Translator — fork

[한국어](README.md) | **English** | [日本語](README.ja.md) | [简体中文](README.zh.md) | [繁體中文](README.zh-TW.md) | [Русский](README.ru.md)

## Differences from the [original repository](https://github.com/astail/drg-chat-translator) (v0.8.7)

| | Original | This fork |
|---|---|---|
| Others' messages in someone else's room | Only you see the translation | Can be sent to everyone ¹ |
| Mark in front of translations | None | Optional, e.g. `[AutoTranslate]` ² |
| Translations in progress when F9 turns it off | May still appear | Dropped |
| F9 ON/OFF notice while you host others | Not shown | Shown only to you |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | Skipped | Translated |
| `hi` `hello` | Translated | Skipped |
| These glossary rules | Others' messages only | Your messages too |
| `run` meaning "flee!" | Read as a mission run | Translated as "flee" |
| Words attached to a nickname, e.g. `tenzzi님` (Claude / OpenAI) | May stay as they are | Translated, so no Korean letters remain in other languages |
| A translation of your message that is identical to what you typed | Sent again | Not sent |

¹ ² have to be turned on in the settings:

1. `as_client = true` in `M.host_relay` in `config.lua` (translations are posted under your name)
2. `M.translation_prefix = "[AutoTranslate] "` in `config.lua`

`settings.ini` is next to `DRGTranslate.exe`. `config.lua` is in the game folder, under `FSD\Binaries\Win64`, in `Mods\DRGTranslate\Scripts` (`ue4ss\Mods\DRGTranslate\Scripts` with some UE4SS versions).

An update of the MOD replaces `config.lua`. Set your own values again (the old file stays in `Mods\DRGTranslate.bak`).

## Install

1. Download `DRGTranslate-….zip` from [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) and unzip it.
2. Run `DRGTranslate.exe` and follow the steps. You need an API key for DeepL, Claude or OpenAI.
3. Keep the window open and start the game.

The program is not signed, so "Windows protected your PC" may appear. Choose "More info" → "Run anyway".

Please report problems with this fork in [its own Issues](https://github.com/roeniss/drg-chat-translator/issues), not to the original author.

---

[MIT License](LICENSE), original work © 2026 astail. Unofficial fan project, not affiliated with Ghost Ship Games.
