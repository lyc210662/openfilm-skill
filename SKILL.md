---
name: openfilm
description: 用 OpenFilm 把视频做成网页来制作:film.html 是时间线,每个镜头是一个画出 frame(t) 的网页,Studio(本地浏览器剪辑器)实时预览并可直接手改。用于做视频/动画/motion graphics/发布会短片/讲解片/产品演示/歌词视频/竖屏短视频,以及检查、剪辑、渲染 MP4。关键词:做视频、做动画、生成视频、剪辑视频、渲染、导出视频、motion graphics、片头、宣传片、film.html、openfilm、OpenFilm Studio。
---

# OpenFilm

开源 AI 视频智能体(v0.2.5,MIT)。已装在本机技能库,CLI 与运行时齐备,**不需要 `npx`、不需要联网**。

## 第一步:先读手册(必须)

动手前用 Read 工具全文读 `~/.workbuddy/skills/openfilm/MANUAL.md`(约 1000 词,是 OpenFilm 的全部约定)。
需要格式细节(时间线语法、页面 API、overrides、字幕)时读同目录 `SPEC.md`。**不要凭记忆写。**

## 命令

统一用包装器(已把 ffmpeg/ffprobe 加到 PATH):

```bash
"$HOME/.workbuddy/skills/openfilm/bin/openfilm" <命令>
```

| 命令 | 作用 |
|---|---|
| `open [文件夹\|URL]` | 新建/打开片子,启动 Studio 并返回 localhost 地址(在写任何内容前先执行) |
| `look [what] [t \| a-b]` | 检查:整片缩略图总览、单帧、区间、媒体文件;并检测"同一 t 必须画出同一画面" |
| `render [a-b]` | 渲染 MP4(`--4k`/`--blur`/`--alpha`);仅当用户明确要文件时 |
| `get [what]` | 用用户自己接的服务生成配音/音乐/图片/视频;未接服务时如实告知去哪接 |
| `skills` / `skill <name>` | 列出/阅读官方风格技能 |
| `doctor` | 环境自检(当前全部通过) |

## 核心模型(细节见 MANUAL)

- 一部片子 = 一个含 `film.html` 的文件夹;`assets/` 放媒体;`.` 开头的目录归工具所有,不要动。
- `film.html`:`<meta name="viewport" content="width=1920, height=1080">` 定画幅;每个 `<section>` 是一条轨道(第一个在最上层);一个 clip 就是一个元素(`<iframe>`/`<video>`/`<img>`/`<audio>`),`#t=in,out` 选段、`at` 定起点、`style` 定位置与外观。
- 页面:网页里设 `window.film = { frame(t), duration, ready, width, height }`。
- **唯一铁律:同一个 t 永远画出同一画面**——渲染会乱序并行取帧。不要动画循环、不要自播放。
- 一个镜头一个页面;页面无声音,所有声音都是 `film.html` 里的 clip。
- 剪长素材只改 `#t=` 与 `speed`,绝不重新编码/切文件;C 位裁剪用 CSS。
- 用户可能在 Studio 里同时改片子:改 `film.html` 前先读一遍,只改你确定要改的部分,保留 `overrides`、`locked` 轨道、`size`。

## 工作流

1. `open <文件夹名>` → 拿 Studio 地址,告知用户"边看边改"。
2. 写 `film.html` + 每镜头一个 `*.html`;素材进 `assets/`。
3. `look` 自检(整片总览 + 一致性),有问题就修。
4. 交付:默认让用户在 Studio 里导出;用户要文件才 `render`。

## 官方风格技能(10 个)

`presets\<name>\SKILL.md` — 需要某种风格时整篇读并照做:

| 预设 | 风格 |
|---|---|
| `motion-graphics` | 动态图形 |
| `collage` | 剪贴/拼贴/手账风 |
| `keynote` | 主题演讲/发布会 |
| `whiteboard` | 白板手绘 |
| `lyric-video` | 歌词视频 |
| `vintage-film` | 复古胶片 |
| `presenter-pip` | 讲者画中画 |
| `screen-demo` | 屏幕演示/产品操作 |
| `replicate` | 复刻参考片 |
| `long-to-short` | 长视频切竖屏短片 |

用户点名风格时优先读对应预设。预设目录只读,用到的素材复制进项目。
这些预设同时也装在 OpenFilm 自己的技能库(`~/Videos/OpenFilm/Skills`),可用 `bin/openfilm skill <name>` 直接打印。

## 环境

- CLI:`~/.workbuddy/skills/openfilm/.runtime/node_modules/openfilm`
- ffmpeg / ffprobe:`~/.workbuddy/skills/openfilm/bin/`(Windows 版已内置,无需另装)
- 无界面 Chromium:`%LOCALAPPDATA%\ms-playwright\chromium_headless_shell-*`(首次缺会自动下载;WebGL 走 GPU,需可用的显卡驱动)
- 项目默认库:`~/Videos/OpenFilm/Projects`
- 出问题先跑 `bin/openfilm doctor`,按报告底部给出的修复建议处理。
