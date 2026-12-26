# DRG Chat Translator — fork

**[한국어](#한국어)** | **[English](#english)**

## 한국어

Deep Rock Galactic 채팅 번역 모드 [astail/drg-chat-translator](https://github.com/astail/drg-chat-translator) v0.8.3 의 포크입니다. 아래 표에 없는 것은 모두 원본과 같으니 [원본 설명서](https://github.com/astail/drg-chat-translator/blob/main/README.ko.md)를 보세요.

| | 원본 | 이 포크 |
|---|---|---|
| 남의 방에서 내 말 | 번역 안 됨 | 모두에게 번역을 보냄 |
| 남의 방에서 남의 말 | 나만 번역을 봄 | 모두에게 보낼 수 있음 ¹ |
| 번역 줄 앞의 표시 | 없음 | `[AutoTranslate]` 등을 붙일 수 있음 ² |
| F9 로 끌 때 번역 중이던 말 | 나올 수 있음 | 안 나옴 |
| Claude Haiku 5.5 | 지원 안 함 | 지원 ³ |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | 번역 안 함 | 번역함 |
| `hi` `hello` | 번역함 | 번역 안 함 |
| 위와 같은 용어집 규칙 | 남의 말에만 적용 | 내 말에도 적용 |
| `run` 이 "뛰어!"라는 뜻일 때 | "런"(미션 한 판)으로 번역 | "뛰어"로 번역 |
| 설치 | exe 제공 | exe 없음, [소스에서 실행](https://github.com/astail/drg-chat-translator/blob/main/docs/DEVELOPMENT.md#ソースから使う) |

기본은 꺼져 있습니다. 켜는 법:

1. `config.lua` 의 `M.host_relay` 에서 `as_client = true` (번역이 내 이름으로 올라갑니다)
2. `config.lua` 에서 `M.translation_prefix = "[AutoTranslate] "`
3. `settings.ini` 에서 `DRGT_CLAUDE_MODEL=claude-haiku-5-5`

## English

A fork of the Deep Rock Galactic chat translation mod [astail/drg-chat-translator](https://github.com/astail/drg-chat-translator) v0.8.3. Anything not in this table works as in the original: see the [original README](https://github.com/astail/drg-chat-translator/blob/main/README.en.md).

| | Original | This fork |
|---|---|---|
| Your messages in someone else's room | Not translated | Translation sent to everyone |
| Others' messages in someone else's room | Only you see the translation | Can be sent to everyone ¹ |
| Mark in front of translations | None | Optional, e.g. `[AutoTranslate]` ² |
| Translations in progress when F9 turns it off | May still appear | Dropped |
| Claude Haiku 5.5 | Not supported | Supported ³ |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | Skipped | Translated |
| `hi` `hello` | Translated | Skipped |
| These glossary rules | Others' messages only | Your messages too |
| `run` meaning "flee!" | Read as a mission run | Translated as "flee" |
| Install | exe provided | No exe, [run from source](https://github.com/astail/drg-chat-translator/blob/main/docs/DEVELOPMENT.md#ソースから使う) |

Off by default. To turn on:

1. `as_client = true` in `M.host_relay` in `config.lua` (translations are posted under your name)
2. `M.translation_prefix = "[AutoTranslate] "` in `config.lua`
3. `DRGT_CLAUDE_MODEL=claude-haiku-5-5` in `settings.ini`

---

[MIT License](LICENSE), original work © 2026 astail. Unofficial fan project, not affiliated with Ghost Ship Games.
