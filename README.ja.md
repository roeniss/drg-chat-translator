# DRG Chat Translator — fork

[한국어](README.md) | [English](README.en.md) | **日本語** | [简体中文](README.zh.md) | [繁體中文](README.zh-TW.md) | [Русский](README.ru.md)

## [元のリポジトリ](https://github.com/astail/drg-chat-translator) (v0.8.7) との違い

| | 元の版 | このフォーク |
|---|---|---|
| 他の人の部屋での他の人の発言 | 訳は自分にだけ見える | 全員に送ることもできる ¹ |
| 訳の前に付ける印 | なし | `[AutoTranslate]` などを付けられる ² |
| F9 で切ったときに翻訳中だった発言 | あとから出ることがある | 出ない |
| 同僚がいる部屋のホストで F9 を押したときのお知らせ | 出ない | 自分にだけ出る |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | 訳さない | 訳す |
| `hi` `hello` | 訳す | 訳さない |
| 上のような用語集のルール | 他の人の発言だけ | 自分の発言にも適用 |
| 「逃げろ！」という意味の `run` | ミッション1回の「ラン」と訳す | 「逃げろ・急げ」と訳す |
| `tenzzi님` のように名前に付いた言葉（Claude / OpenAI） | そのまま残ることがある | 訳すので、他の言語にハングルが残らない |
| 自分の発言の訳が原文と同じとき | もう一度送る | 送らない |

¹ ² は、設定を自分で変えると有効になります。

1. `config.lua` の `M.host_relay` で `as_client = true`（訳は自分の名前で送られます）
2. `config.lua` で `M.translation_prefix = "[AutoTranslate] "`

`settings.ini` は `DRGTranslate.exe` と同じ場所にあります。`config.lua` はゲームフォルダの `FSD\Binaries\Win64` の下の `Mods\DRGTranslate\Scripts`（UE4SS のバージョンによっては `ue4ss\Mods\DRGTranslate\Scripts`）にあります。

MOD が更新されると `config.lua` は新しいファイルに置き換わります。自分で変えた値は入れ直してください（前のファイルは `Mods\DRGTranslate.bak` に残ります）。

## インストール

1. [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) から `DRGTranslate-….zip` をダウンロードして展開します。
2. `DRGTranslate.exe` を起動し、案内に従います。翻訳サービス（DeepL / Claude / OpenAI）の API キーが必要です。
3. ウィンドウを開いたままゲームを起動します。

署名のないプログラムなので、「Windows によって PC が保護されました」と出ることがあります。「詳細情報」→「実行」で進めてください。

このフォークの問題は、元の作者ではなく[このリポジトリの Issues](https://github.com/roeniss/drg-chat-translator/issues) に知らせてください。

---

[MIT License](LICENSE)、元の著作物 © 2026 astail。Ghost Ship Games とは無関係の非公式ファンプロジェクトです。
