# DRG Chat Translator — fork

[한국어](README.md) | **English** | [日本語](README.ja.md) | [简体中文](README.zh.md) | [繁體中文](README.zh-TW.md) | [Русский](README.ru.md)

## Differences from the [original repository](https://github.com/astail/drg-chat-translator) (v0.8.3)

| | Original | This fork |
|---|---|---|
| Your messages in someone else's room | Not translated | Translation sent to everyone |
| Others' messages in someone else's room | Only you see the translation | Can be sent to everyone ¹ |
| Mark in front of translations | None | Optional, e.g. `[AutoTranslate]` ² |
| Translations in progress when F9 turns it off | May still appear | Dropped |
| Your messages occasionally left untranslated | Happens | Fixed |
| Translating with Claude Haiku 5.5 | Sometimes adds an unneeded English note after the translation | Translation only ³ |
| The same line from the same dwarf again within 10 seconds | Handled every time | Translated once |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | Skipped | Translated |
| `hi` `hello` | Translated | Skipped |
| These glossary rules | Others' messages only | Your messages too |
| `run` meaning "flee!" | Read as a mission run | Translated as "flee" |

¹ ² ³ have to be turned on in the settings:

1. `as_client = true` in `M.host_relay` in `config.lua` (translations are posted under your name)
2. `M.translation_prefix = "[AutoTranslate] "` in `config.lua`
3. `DRGT_CLAUDE_MODEL=claude-haiku-5-5` in `settings.ini`

`settings.ini` is next to `DRGTranslate.exe`. `config.lua` is in the game folder, under `FSD\Binaries\Win64`, in `Mods\DRGTranslate\Scripts` (`ue4ss\Mods\DRGTranslate\Scripts` with some UE4SS versions).

## Install

1. Download `DRGTranslate-….zip` from [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) and unzip it.
2. Run `DRGTranslate.exe` and follow the steps. You need an API key for DeepL, Claude or OpenAI.
3. Keep the window open and start the game.

The program is not signed, so "Windows protected your PC" may appear. Choose "More info" → "Run anyway".

Please report problems with this fork in [its own Issues](https://github.com/roeniss/drg-chat-translator/issues), not to the original author.

---

[MIT License](LICENSE), original work © 2026 astail. Unofficial fan project, not affiliated with Ghost Ship Games.
