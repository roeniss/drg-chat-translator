# DRG Chat Translator — fork

[astail/drg-chat-translator](https://github.com/astail/drg-chat-translator) v0.8.3 의 포크입니다. Deep Rock Galactic 의 채팅을 자동 번역하는 모드입니다.

*Ghost Ship Games 와 무관한 비공식 팬 프로젝트입니다.*

**[한국어](#한국어)** | **[English](#english)**

---

## 한국어

이 문서에는 **원본과 달라진 점만** 적었습니다. API 키 준비, 설정, 문제 해결 등 나머지는 모두 원본과 같으니 [원본 저장소의 한국어 설명서](https://github.com/astail/drg-chat-translator/blob/main/README.ko.md)를 보세요. 이 저장소의 `README.*.md` 와 `docs/` 는 원본 그대로입니다.

### 게임 안에서 달라진 점

| | 원본 | 이 포크 |
|---|---|---|
| 남의 방에서 **내가 한 말** | 번역되지 않음 | 번역되어 모두에게 전송됨 |
| 남의 방에서 **남이 한 말** | 번역이 나에게만 보임 | `as_client = true` 로 하면 모두에게 보임 |
| 번역 줄 앞의 표시 | 전송·중계되는 번역에는 없음 | `translation_prefix` 로 붙일 수 있음 (예: `[AutoTranslate] `) |
| 같은 표시로 시작하는 남의 메시지 | — | 다시 번역하지 않음 |
| F9 로 끌 때 번역 중이던 말 | 끈 뒤에도 나올 수 있음 | 나오지 않음 |

남의 방에서 내 말이 번역되지 않던 이유는, 원본이 지켜보는 `Server_NewMessage` 가 방장의 PC 에서만 실행되기 때문입니다. 이 포크는 채팅창이 보내기 직전에 내 PC 에서 부르는 `GetChatSenderType` 도 함께 지켜봅니다.

### 새 설정

`mod/DRGTranslate/Scripts/config.lua` 에 있으며, **둘 다 기본값은 꺼짐**입니다. 바꾼 뒤에는 게임을 다시 켜야 합니다.

```lua
M.host_relay = {
    as_client = true,                        -- 남의 방에서도 남의 말의 번역을 모두에게 보냄
    ...
}
M.translation_prefix = "[AutoTranslate] "    -- 모두에게 가는 번역 앞에 붙는 표시
```

- `as_client` 를 켜면 번역이 **내 이름으로** 남의 방 채팅에 올라갑니다. 싫어하는 사람이 있으면 F9 로 끄세요.
- 나에게만 보이는 번역의 형식은 원본처럼 `settings.ini` 의 `DRGT_INCOMING_FORMAT` 으로 바꿉니다.

### 번역에서 달라진 점

- **Claude Haiku 5.5 지원.** `settings.ini` 에 `DRGT_CLAUDE_MODEL=claude-haiku-5-5` 라고 쓰면 됩니다. 이 모델이 번역문에 영어 설명을 덧붙이던 문제도 막았습니다. (기본 모델은 원본과 같습니다.)
- `run` 이 "뛰어!"라는 뜻일 때(`drop pod is here run`)는 그렇게 번역하도록 지시문을 고쳤습니다.
- 용어집: 원본이 무시하던 `ggs` `gg wp` `glhf` `r` `rdy` `nt` 를 번역하고, `hi` `hello` 는 번역하지 않습니다. `gg` 는 원본처럼 무시합니다.

### 설치

> 원본의 릴리스(`DRGTranslate.exe`)에는 위 변경이 **들어 있지 않습니다.** 이 포크는 exe 를 배포하지 않으므로 소스에서 실행해야 합니다.

[원본의 "소스에서 사용하기"(일본어)](https://github.com/astail/drg-chat-translator/blob/main/docs/DEVELOPMENT.md#ソースから使う) 순서를 따르되, 원본 대신 이 저장소를 받으세요.

```
git clone https://github.com/roeniss/drg-chat-translator.git
```

---

## English

A fork of [astail/drg-chat-translator](https://github.com/astail/drg-chat-translator) v0.8.3, a mod that translates Deep Rock Galactic chat. *Unofficial fan project, not affiliated with Ghost Ship Games.*

This page lists **only what differs from the original**. For everything else (API keys, settings, troubleshooting) see the [original English README](https://github.com/astail/drg-chat-translator/blob/main/README.en.md). The `README.*.md` files and `docs/` in this repository are the original's, unchanged.

### In the game

| | Original | This fork |
|---|---|---|
| **Your own messages** in someone else's room | Not translated | Translated and sent to everyone |
| **Other players' messages** in someone else's room | Translation visible only to you | Visible to everyone with `as_client = true` |
| Mark in front of translations | None on sent or relayed lines | Optional, with `translation_prefix` (e.g. `[AutoTranslate] `) |
| Messages from others starting with that mark | — | Not translated again |
| Translations in progress when you turn it off with F9 | May still appear | Dropped |

Your own messages were missed because the original hooks `Server_NewMessage`, which runs only on the host's PC. This fork also hooks `GetChatSenderType`, which the chat box calls on your own PC right before sending.

### New settings

In `mod/DRGTranslate/Scripts/config.lua`, **both off by default**. Restart the game after changing them.

```lua
M.host_relay = {
    as_client = true,                        -- relay in rooms hosted by others too
    ...
}
M.translation_prefix = "[AutoTranslate] "    -- put in front of translations everyone sees
```

With `as_client`, translations are posted in other people's rooms **under your name**. Press F9 to stop if someone minds.

### Translation

- **Claude Haiku 5.5 support**: set `DRGT_CLAUDE_MODEL=claude-haiku-5-5` in `settings.ini`. Remarks this model added to translations no longer reach the chat. (The default model is the original's.)
- `run` used as an order (`drop pod is here run`) is translated as "hurry / flee".
- Glossary: `ggs` `gg wp` `glhf` `r` `rdy` `nt`, skipped by the original, are now translated; `hi` and `hello` are now skipped. `gg` is still skipped.

### Install

> The original's release (`DRGTranslate.exe`) does **not** contain these changes. This fork ships no exe, so run it from source.

Follow the original's [guide to running from source (Japanese)](https://github.com/astail/drg-chat-translator/blob/main/docs/DEVELOPMENT.md#ソースから使う), but clone this repository:

```
git clone https://github.com/roeniss/drg-chat-translator.git
```

---

## License

[MIT License](LICENSE). Original work © 2026 astail.
