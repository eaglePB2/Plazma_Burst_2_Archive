# Plazma Burst 2 历史资料库

> 我能找到的所有 Plazma Burst 2（以及 Plazma Burst: Forward to the Past）版本，可直接游玩，也附有反编译内容，全部集中在这里。

![GitHub all releases](https://img.shields.io/github/downloads/eaglePB2/Plazma_Burst_2_Archive/total?style=for-the-badge) ![GitHub last commit](https://img.shields.io/github/last-commit/eaglePB2/Plazma_Burst_2_Archive?style=for-the-badge)

其他语言：[English](README.md)

## 还记得这个吗？

https://user-images.githubusercontent.com/46810904/136000603-4e12a8ef-e2d6-42b5-9df1-e2222302f04a.mp4

## 这到底是什么东西？

给怀念旧版 Plazma Burst 2 的玩家、想用旧版本 speedrun 的人，以及想玩到自己从没玩过的版本的人。

资料库共收录 **56 个版本**：

| 系列 | 版本 |
|---|---|
| Plazma Burst: Forward to the Past | 1.02、1.5、1.7、2.0 |
| Plazma Burst 2 原型版本 | re10、re13、re18、re31（Eric Gurt 于 2024 年愚人节公开的早期版本） |
| Plazma Burst 2 | 1.0 → 1.59，包括 1.40 的测试版（alpha → sigma） |
| Plazma Burst 2 未发布版本 | 1.45 Dev 1 与 2、1.45、1.47 Dev 1 与 2、1.47.1、1.49.1 |
| Plazma Burst 2 愚人节版本 | 2018（1.28）、2020（1.33）、2021（1.35，两个版本）、2024（1.47.1「Speedworld」） |

未发布版本是从保存下来的开发文件中找回的，在各自的发布页面上都有标注。

愚人节版本是旁支：每个版本都接在它所基于的版本之后，不在主线上，所以不会打乱正常版本之间的历史。

## 如何下载？

1. 打开 [**Releases**](https://github.com/eaglePB2/Plazma_Burst_2_Archive/releases)。
2. 找到你要的版本，展开 **Assets**，下载 `.swf` 文件。
3. 用 Flash 播放器打开，例如独立的 Flash Player 投影器，或 [Ruffle](https://ruffle.rs/)。

原型版本、测试版、开发版和愚人节版本都标为 **Pre-release**。

## 浏览源代码

每个版本是一个 commit，并打上该版本的 tag，里面是该版本完整的反编译内容：`scripts`（ActionScript）、`sprites`、`shapes`、`sounds`、`images`、`fonts`、`texts` 等。

- **查看某个版本：** 从分支/标签菜单中选择，或打开 `https://github.com/eaglePB2/Plazma_Burst_2_Archive/tree/<tag>`，例如 [`tree/v1.40`](https://github.com/eaglePB2/Plazma_Burst_2_Archive/tree/v1.40)。
- **比较两个版本的改动：** `https://github.com/eaglePB2/Plazma_Burst_2_Archive/compare/<旧版本>...<新版本>`，例如 [`compare/v1.47...v1.47.1`](https://github.com/eaglePB2/Plazma_Burst_2_Archive/compare/v1.47...v1.47.1)。
- **愚人节版本改了什么：** 和它的基础版本比较，例如 [`compare/v1.33...v1.33-aprilfools`](https://github.com/eaglePB2/Plazma_Burst_2_Archive/compare/v1.33...v1.33-aprilfools)。
- **离线浏览：** `git clone` 本仓库，然后 `git checkout <tag>`。

`main` 是最新版本（目前为 v1.59）。

### 说明

- 所有版本都用同一方式导出：[JPEXS FFDec](https://github.com/jindrapetrik/jpexs-decompiler) 26.6.0（`-export all`），所以版本间的差异反映的是真正的改动，而不是导出风格不同。不过版本之间的符号 ID 仍可能被重新编号。
- 在 1.47 时期的版本中，FFDec 处理某个 sprite 的一帧时会崩溃，所以这些导出缺少那一帧；发布页面里的 `.swf` 是完整的。
- 已发布版本的 commit 日期是原始上传日期，未发布版本是文件最后保存的时间，愚人节版本和原型版本是当年的 4 月 1 日（原型版本的真实制作日期不明），所以日期不一定按顺序排列。
- [`versions.txt`](versions.txt) 列出每个版本的来源和日期。[`tools/rebuild.sh`](tools/rebuild.sh) 会根据它重建整个历史（包括愚人节旁支版本），所以日后找到的版本可以插到正确的位置。

## 版权

Plazma Burst 由 Eric Gurt 制作。本资料库是玩家自发的保存项目，与他无关。反编译内容仅供参考和保存之用。

祝你寻宝愉快！
