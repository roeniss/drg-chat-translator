# DRG Chat Translator — fork

[한국어](README.md) | [English](README.en.md) | [日本語](README.ja.md) | [简体中文](README.zh.md) | **繁體中文** | [Русский](README.ru.md)

## 與[原儲存庫](https://github.com/astail/drg-chat-translator) (v0.8.7) 的差異

| | 原版 | 本 fork |
|---|---|---|
| 在別人房間裡別人說的話 | 只有自己看得到譯文 | 可以傳給所有人 ¹ |
| 譯文前的標記 | 無 | 可以加上 `[AutoTranslate]` 等標記 ² |
| 按 F9 關閉時正在翻譯的話 | 之後仍可能出現 | 不會出現 |
| 當房主且有隊友時按 F9 的提示 | 不顯示 | 只有自己看得到 |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | 不翻譯 | 翻譯 |
| `hi` `hello` | 翻譯 | 不翻譯 |
| 上述詞彙表規則 | 只用於別人的話 | 也用於自己的話 |
| 表示「快跑！」的 `run` | 當作「一場任務」來翻譯 | 翻譯成「快跑」 |
| 像 `tenzzi님` 這樣接在暱稱後的詞（Claude / OpenAI） | 可能原樣保留 | 會翻譯，其他語言中不殘留韓文 |
| 自己訊息的譯文與原文相同時 | 再傳送一次 | 不傳送 |

¹ ² 需要自行修改設定才會啟用。

1. 在 `config.lua` 的 `M.host_relay` 中設定 `as_client = true`（譯文會以你的名字送出）
2. 在 `config.lua` 中設定 `M.translation_prefix = "[AutoTranslate] "`

`settings.ini` 與 `DRGTranslate.exe` 在同一個資料夾。`config.lua` 在遊戲資料夾 `FSD\Binaries\Win64` 下的 `Mods\DRGTranslate\Scripts`（視 UE4SS 版本，也可能是 `ue4ss\Mods\DRGTranslate\Scripts`）。

MOD 更新時 `config.lua` 會被新檔案取代。請重新填入自己改過的值（舊檔案保留在 `Mods\DRGTranslate.bak`）。

## 安裝

1. 從 [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) 下載 `DRGTranslate-….zip` 並解壓縮。
2. 執行 `DRGTranslate.exe`，依照提示操作。需要翻譯服務（DeepL / Claude / OpenAI）的 API 金鑰。
3. 保持視窗開啟，然後啟動遊戲。

程式沒有簽章，可能會出現「Windows 已保護您的電腦」的提示。點選「其他資訊」→「仍要執行」即可。

本 fork 的問題請回報到[本儲存庫的 Issues](https://github.com/roeniss/drg-chat-translator/issues)，不要回報給原作者。

---

[MIT License](LICENSE)，原作品 © 2026 astail。非官方粉絲專案，與 Ghost Ship Games 無關。
