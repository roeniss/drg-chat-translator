# DRG Chat Translator — fork

[한국어](README.md) | [English](README.en.md) | [日本語](README.ja.md) | [简体中文](README.zh.md) | **繁體中文** | [Русский](README.ru.md)

## 與[原儲存庫](https://github.com/astail/drg-chat-translator) (v0.8.3) 的差異

| | 原版 | 本 fork |
|---|---|---|
| 在別人房間裡自己說的話 | 不翻譯 | 把譯文傳給所有人 |
| 在別人房間裡別人說的話 | 只有自己看得到譯文 | 可以傳給所有人 ¹ |
| 譯文前的標記 | 無 | 可以加上 `[AutoTranslate]` 等標記 ² |
| 按 F9 關閉時正在翻譯的話 | 之後仍可能出現 | 不會出現 |
| 自己的話偶爾沒有被翻譯的問題 | 存在 | 已修正 |
| 用 Claude Haiku 5.5 翻譯時 | 譯文後面有時會多出不必要的英文說明 | 只顯示譯文 ³ |
| 同一玩家 10 秒內重複傳送的相同訊息 | 每次都處理 | 只翻譯一次 |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | 不翻譯 | 翻譯 |
| `hi` `hello` | 翻譯 | 不翻譯 |
| 上述詞彙表規則 | 只用於別人的話 | 也用於自己的話 |
| 表示「快跑！」的 `run` | 當作「一場任務」來翻譯 | 翻譯成「快跑」 |

¹ ² ³ 需要自行修改設定才會啟用。

1. 在 `config.lua` 的 `M.host_relay` 中設定 `as_client = true`（譯文會以你的名字送出）
2. 在 `config.lua` 中設定 `M.translation_prefix = "[AutoTranslate] "`
3. 在 `settings.ini` 中設定 `DRGT_CLAUDE_MODEL=claude-haiku-5-5`

`settings.ini` 與 `DRGTranslate.exe` 在同一個資料夾。`config.lua` 在遊戲資料夾 `FSD\Binaries\Win64` 下的 `Mods\DRGTranslate\Scripts`（視 UE4SS 版本，也可能是 `ue4ss\Mods\DRGTranslate\Scripts`）。

## 安裝

1. 從 [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) 下載 `DRGTranslate-….zip` 並解壓縮。
2. 執行 `DRGTranslate.exe`，依照提示操作。需要翻譯服務（DeepL / Claude / OpenAI）的 API 金鑰。
3. 保持視窗開啟，然後啟動遊戲。

程式沒有簽章，可能會出現「Windows 已保護您的電腦」的提示。點選「其他資訊」→「仍要執行」即可。

本 fork 的問題請回報到[本儲存庫的 Issues](https://github.com/roeniss/drg-chat-translator/issues)，不要回報給原作者。

---

[MIT License](LICENSE)，原作品 © 2026 astail。非官方粉絲專案，與 Ghost Ship Games 無關。
