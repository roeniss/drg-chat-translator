# DRG Chat Translator — fork

[한국어](README.md) | [English](README.en.md) | [日本語](README.ja.md) | [简体中文](README.zh.md) | [繁體中文](README.zh-TW.md) | **Русский**

## Отличия от [исходного репозитория](https://github.com/astail/drg-chat-translator) (v0.8.7)

| | Оригинал | Этот форк |
|---|---|---|
| Чужие сообщения в чужой комнате | Перевод видите только вы | Можно отправлять всем ¹ |
| Метка перед переводом | Нет | Можно добавить, например `[AutoTranslate]` ² |
| Сообщения, которые переводились в момент выключения по F9 | Могут появиться позже | Не появляются |
| Уведомление по F9, когда вы хост и есть другие игроки | Не показывается | Видно только вам |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | Не переводятся | Переводятся |
| `hi` `hello` | Переводятся | Не переводятся |
| Эти правила глоссария | Только для чужих сообщений | И для ваших сообщений |
| `run` в значении «беги!» | Переводится как прохождение миссии | Переводится как «беги» |

¹ ² нужно включить в настройках самостоятельно.

1. `as_client = true` в `M.host_relay` в `config.lua` (переводы отправляются от вашего имени)
2. `M.translation_prefix = "[AutoTranslate] "` в `config.lua`

`settings.ini` лежит рядом с `DRGTranslate.exe`. `config.lua` находится в папке игры, внутри `FSD\Binaries\Win64`, в `Mods\DRGTranslate\Scripts` (в некоторых версиях UE4SS — `ue4ss\Mods\DRGTranslate\Scripts`).

## Установка

1. Скачайте `DRGTranslate-….zip` из [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) и распакуйте.
2. Запустите `DRGTranslate.exe` и следуйте подсказкам. Нужен API-ключ DeepL, Claude или OpenAI.
3. Не закрывайте окно и запустите игру.

У программы нет подписи, поэтому может появиться сообщение «Система Windows защитила ваш компьютер». Нажмите «Подробнее» → «Выполнить в любом случае».

О проблемах этого форка сообщайте в [Issues этого репозитория](https://github.com/roeniss/drg-chat-translator/issues), а не автору оригинала.

---

[MIT License](LICENSE), исходная работа © 2026 astail. Неофициальный фанатский проект, не связан с Ghost Ship Games.
