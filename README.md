# DRG Chat Translator — fork

**한국어** | [English](README.en.md) | [日本語](README.ja.md) | [简体中文](README.zh.md) | [繁體中文](README.zh-TW.md) | [Русский](README.ru.md)

## [원본 저장소](https://github.com/astail/drg-chat-translator) (v0.8.7) 와 다른 점

| | 원본 | 이 포크 |
|---|---|---|
| 남의 방에서 남의 말 | 나만 번역을 봄 | 모두에게 보낼 수 있음 ¹ |
| 번역 줄 앞의 표시 | 없음 | `[AutoTranslate]` 등을 붙일 수 있음 ² |
| F9 로 끌 때 번역 중이던 말 | 나올 수 있음 | 안 나옴 |
| 방장일 때(팀원 있음) F9 ON/OFF 안내 | 안 뜸 | 나에게만 뜸 |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | 번역 안 함 | 번역함 |
| `hi` `hello` | 번역함 | 번역 안 함 |
| 위와 같은 용어집 규칙 | 남의 말에만 적용 | 내 말에도 적용 |
| `run` 이 "뛰어!"라는 뜻일 때 | "런"(미션 한 판)으로 번역 | "뛰어"로 번역 |
| `tenzzi님` 처럼 닉네임에 붙은 말 (Claude / OpenAI) | 그대로 남을 수 있음 | 번역해서 다른 언어에 한글이 안 남음 |
| 내 말의 번역이 원문과 똑같을 때 | 한 번 더 보냄 | 안 보냄 |

¹ ² 은 설정을 직접 바꿔야 켜집니다.

1. `config.lua` 의 `M.host_relay` 에서 `as_client = true` (번역이 내 이름으로 올라갑니다)
2. `config.lua` 에서 `M.translation_prefix = "[AutoTranslate] "`

`settings.ini` 는 `DRGTranslate.exe` 옆에, `config.lua` 는 게임 폴더의 `FSD\Binaries\Win64` 아래 `Mods\DRGTranslate\Scripts` (UE4SS 버전에 따라 `ue4ss\Mods\DRGTranslate\Scripts`) 에 있습니다.

MOD 가 업데이트되면 `config.lua` 는 새 파일로 바뀝니다. 직접 고친 값은 다시 넣어 주세요 (이전 파일은 `Mods\DRGTranslate.bak` 에 남습니다).

## 설치

1. [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) 에서 `DRGTranslate-….zip` 을 받아 압축을 풉니다.
2. `DRGTranslate.exe` 를 실행하고 안내를 따릅니다. 번역 서비스(DeepL / Claude / OpenAI)의 API 키가 필요합니다.
3. 창을 켜 둔 채 게임을 시작합니다.

서명이 없는 프로그램이라 "Windows의 PC 보호" 경고가 뜰 수 있습니다. "추가 정보" → "실행"을 누르면 됩니다.

포크에서 생긴 문제는 원작자가 아니라 [이 저장소의 Issues](https://github.com/roeniss/drg-chat-translator/issues) 에 알려 주세요.

---

[MIT License](LICENSE), 원본 © 2026 astail. Ghost Ship Games 와 무관한 비공식 팬 프로젝트입니다.
