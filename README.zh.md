# DRG Chat Translator — fork

[한국어](README.md) | [English](README.en.md) | [日本語](README.ja.md) | **简体中文** | [繁體中文](README.zh-TW.md) | [Русский](README.ru.md)

## 与[原仓库](https://github.com/astail/drg-chat-translator) (v0.8.3) 的区别

| | 原版 | 本 fork |
|---|---|---|
| 在别人房间里自己说的话 | 不翻译 | 把译文发给所有人 |
| 在别人房间里别人说的话 | 只有自己能看到译文 | 可以发给所有人 ¹ |
| 译文前的标记 | 无 | 可以加上 `[AutoTranslate]` 等标记 ² |
| 按 F9 关闭时正在翻译的话 | 之后仍可能出现 | 不会出现 |
| 自己的话偶尔没有被翻译的问题 | 存在 | 已修复 |
| 用 Claude Haiku 5.5 翻译时 | 译文后面有时会多出不必要的英文说明 | 只显示译文 ³ |
| 同一玩家 10 秒内重复发送的相同消息 | 每次都处理 | 只翻译一次 |
| `ggs` `gg wp` `glhf` `r` `rdy` `nt` | 不翻译 | 翻译 |
| `hi` `hello` | 翻译 | 不翻译 |
| 上述词汇表规则 | 只用于别人的话 | 也用于自己的话 |
| 表示“快跑！”的 `run` | 当作“一局任务”来翻译 | 翻译成“快跑” |

¹ ² ³ 需要自己修改设置才会启用。

1. 在 `config.lua` 的 `M.host_relay` 中设置 `as_client = true`（译文会以你的名字发出）
2. 在 `config.lua` 中设置 `M.translation_prefix = "[AutoTranslate] "`
3. 在 `settings.ini` 中设置 `DRGT_CLAUDE_MODEL=claude-haiku-5-5`

`settings.ini` 与 `DRGTranslate.exe` 在同一文件夹。`config.lua` 在游戏文件夹 `FSD\Binaries\Win64` 下的 `Mods\DRGTranslate\Scripts`（视 UE4SS 版本，也可能是 `ue4ss\Mods\DRGTranslate\Scripts`）。

## 安装

1. 从 [Releases](https://github.com/roeniss/drg-chat-translator/releases/latest) 下载 `DRGTranslate-….zip` 并解压。
2. 运行 `DRGTranslate.exe`，按提示操作。需要翻译服务（DeepL / Claude / OpenAI）的 API 密钥。
3. 保持窗口打开，然后启动游戏。

程序没有签名，可能会出现“Windows 已保护你的电脑”的提示。点击“更多信息”→“仍要运行”即可。

本 fork 的问题请反馈到[本仓库的 Issues](https://github.com/roeniss/drg-chat-translator/issues)，不要反馈给原作者。

---

[MIT License](LICENSE)，原作品 © 2026 astail。非官方粉丝项目，与 Ghost Ship Games 无关。
