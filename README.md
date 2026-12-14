# openfilm-skill

**OpenFilm** 的 WorkBuddy Skill 包（v0.2.5，Windows x64 完整版，**已内置 ffmpeg / ffprobe**）。

OpenFilm 把视频当作网页来做：`film.html` 是时间线，每个镜头是一个「给定 `frame(t)` 就画出画面」的网页，Studio 在本地浏览器里实时预览、可直接手改，最后渲染成 MP4。

适合：视频 / 动画 / motion graphics / 发布会短片 / 讲解片 / 产品演示 / 歌词视频 / 竖屏短视频。

---

## 为什么带二进制

`bin/` 里有 `ffmpeg.exe`（82.8MB）和 `ffprobe.exe`（82.7MB），git 对象合计约 **176MB**。

这么做的原因：clone 下来就能 `render`，不用再装 ffmpeg、不用联网下载、不受网络限制影响。**代价是 clone 一次要拉 176MB。** 只想要这套 skill 而不想要二进制？可以 `git clone --filter=blob:none` 后按需拉取，或自行从 [gyan.dev](https://www.gyan.dev/ffmpeg/builds/) 取 ffmpeg 6.1.1 essentials 放进 `bin/`。

---

## 依赖

| 依赖 | 版本 / 说明 |
|---|---|
| **WorkBuddy** | Skill 宿主，读取本目录的 `SKILL.md` |
| **Node.js** | **22+**，需在 `PATH` 里（或用 `OPENFILM_NODE` 指定绝对路径） |
| **Windows x64** | `bin/` 里是 Windows 可执行文件，macOS / Linux 请改用官方 npm 包 |
| **Chromium（自动）** | 渲染用 `chromium_headless_shell`，缺了会自动下载到 `%LOCALAPPDATA%\ms-playwright` |
| **GPU 驱动** | WebGL 渲染走显卡，驱动过旧会报 WebGL 相关错误 |

---

## 安装

```powershell
# Windows PowerShell
git clone https://github.com/lyc210662/openfilm-skill.git "$env:USERPROFILE\.workbuddy\skills\openfilm"
```

```bash
# Git Bash / macOS（仅取代码，二进制自行替换）
git clone https://github.com/lyc210662/openfilm-skill.git ~/.workbuddy/skills/openfilm
```

装完自检：

```bash
~/.workbuddy/skills/openfilm/bin/openfilm doctor
```

报告全绿即可用。有红项按报告底部给的修复建议处理。

---

## 用法

```bash
OF="$HOME/.workbuddy/skills/openfilm/bin/openfilm"

$OF open 新片名      # 建片 + 启动 Studio，返回 localhost 地址
$OF look             # 检查：整片缩略图总览、单帧、区间
$OF render           # 渲染 MP4（--4k / --blur / --alpha）
$OF skills           # 列官方风格技能
$OF doctor           # 环境自检
```

写片子前**先读** `MANUAL.md`（约 1000 词，是 OpenFilm 的全部约定），格式细节查 `SPEC.md`。

**唯一铁律**：同一个 `t` 永远画出同一画面 —— 渲染会乱序并行取帧，所以不要动画循环、不要自播放。

### 自带的 10 个风格预设

`presets/<name>/SKILL.md`：

| 预设 | 风格 |
|---|---|
| `motion-graphics` | 动态图形 |
| `collage` | 剪贴 / 拼贴 / 手账 |
| `keynote` | 主题演讲 / 发布会 |
| `whiteboard` | 白板手绘 |
| `lyric-video` | 歌词视频 |
| `vintage-film` | 复古胶片 |
| `presenter-pip` | 讲者画中画 |
| `screen-demo` | 屏幕演示 / 产品操作 |
| `replicate` | 复刻参考片 |
| `long-to-short` | 长视频切竖屏短片 |

---

## 目录结构

```
.
├── SKILL.md            # WorkBuddy 读取的入口
├── MANUAL.md           # OpenFilm 全部约定（写片前必读）
├── SPEC.md             # 时间线语法 / 页面 API / overrides / 字幕
├── bin/
│   ├── openfilm        # bash 包装器（把 ffmpeg/ffprobe 加进 PATH，再跑 CLI）
│   ├── openfilm.cmd    # Windows 包装器
│   ├── ffmpeg.exe      # 6.1.1 essentials (gyan.dev, GPL)
│   └── ffprobe.exe
├── .runtime/
│   ├── package.json    # @ffmpeg-installer / @ffprobe-installer / openfilm
│   └── node_modules/   # openfilm v0.2.5 + playwright-core
└── presets/            # 10 个官方风格技能
```

---

## 授权

- OpenFilm 本体：**MIT**（npm `openfilm` v0.2.5）
- `bin/ffmpeg.exe` `bin/ffprobe.exe`：FFmpeg **6.1.1 essentials build（gyan.dev）**，GPL v3。二进制原样分发，未做修改。源码：<https://ffmpeg.org/download.html> · 构建：<https://www.gyan.dev/ffmpeg/builds/> · 许可全文：<https://www.gnu.org/licenses/gpl-3.0.html>
- `playwright-core` 等 node_modules 依赖：Apache-2.0 / MIT，见各自目录下的 LICENSE
- 本仓库自身的包装脚本与文档：MIT，见 [LICENSE](LICENSE)

如需商业分发，请自行核对 ffmpeg 的 GPL 义务（含源码提供方式）。

---

## 配套

本 skill 只负责「渲染与剪辑」。要做「纯黑底 + 米白大字 + 红金高亮 + 荧光火柴人」这一具体风格的知识短片流水线，配：

**https://github.com/lyc210662/vector-motion-video**
