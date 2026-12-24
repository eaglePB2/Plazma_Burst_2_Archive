# Plazma Burst 2 Archive

> Every version of Plazma Burst 2 (and Plazma Burst: Forward to the Past) I could find, playable and decompiled, in one place.

![GitHub all releases](https://img.shields.io/github/downloads/eaglePB2/Plazma_Burst_2_Archive/total?style=for-the-badge) ![GitHub last commit](https://img.shields.io/github/last-commit/eaglePB2/Plazma_Burst_2_Archive?style=for-the-badge)

Read this in other languages: [简体中文](README.zh-CN.md)

## Still remember this one?

https://user-images.githubusercontent.com/46810904/136000603-4e12a8ef-e2d6-42b5-9df1-e2222302f04a.mp4

## What is this?

For anyone who misses an older Plazma Burst 2, wants an old build to speedrun, or wants to see versions they never got to play.

The archive holds **56 versions**:

| Series | Versions |
|---|---|
| Plazma Burst: Forward to the Past | 1.02, 1.5, 1.7, 2.0 |
| Plazma Burst 2 prototypes | re10, re13, re18, re31 (early builds published by Eric Gurt on April Fools 2024) |
| Plazma Burst 2 | 1.0 → 1.59, including the 1.40 test builds (alpha → sigma) |
| Plazma Burst 2, never released | 1.45 Dev 1 & 2, 1.45, 1.47 Dev 1 & 2, 1.47.1, 1.49.1 |
| Plazma Burst 2, April Fools | 2018 (1.28), 2020 (1.33), 2021 (1.35, two builds), 2024 (1.47.1 "Speedworld") |

The unreleased builds were recovered from saved development files. They are marked as such on their release pages.

The April Fools builds are side branches: each one sits on top of the version it was made from, outside the main line, so they never clutter the normal version-to-version history.

## Download a version

1. Open [**Releases**](https://github.com/eaglePB2/Plazma_Burst_2_Archive/releases).
2. Find the version you want, open **Assets** and download the `.swf`.
3. Play it in a Flash player, for example the standalone Flash Player projector or [Ruffle](https://ruffle.rs/).

Prototypes, test builds, dev builds and April Fools builds are marked **Pre-release**.

## Browse the source

Each version is one commit, tagged with its version, holding that version's full decompiled content: `scripts` (ActionScript), `sprites`, `shapes`, `sounds`, `images`, `fonts`, `texts` and so on.

- **One version:** pick it from the branch/tag menu, or go to `https://github.com/eaglePB2/Plazma_Burst_2_Archive/tree/<tag>`, e.g. [`tree/v1.40`](https://github.com/eaglePB2/Plazma_Burst_2_Archive/tree/v1.40).
- **What changed between two versions:** `https://github.com/eaglePB2/Plazma_Burst_2_Archive/compare/<old>...<new>`, e.g. [`compare/v1.47...v1.47.1`](https://github.com/eaglePB2/Plazma_Burst_2_Archive/compare/v1.47...v1.47.1).
- **What an April Fools build changed:** compare it with its base, e.g. [`compare/v1.33...v1.33-aprilfools`](https://github.com/eaglePB2/Plazma_Burst_2_Archive/compare/v1.33...v1.33-aprilfools).
- **Offline:** `git clone` the repo, then `git checkout <tag>`.

`main` is the newest version (currently v1.59).

### Notes

- Every version was exported the same way, with [JPEXS FFDec](https://github.com/jindrapetrik/jpexs-decompiler) 26.6.0 (`-export all`), so diffs show real changes rather than export-style noise. Symbol IDs can still be renumbered between versions.
- In the 1.47-era builds, FFDec crashes on one frame of one sprite. That single frame is missing from those exports; the `.swf` in the release is complete.
- Commit dates are the original upload date for published versions, the last-saved time of the file for unreleased builds, and 1 April of their year for April Fools builds and the prototypes (whose real build dates are unknown). So the dates do not always run in order.
- [`versions.txt`](versions.txt) lists every version with its source and date. [`tools/rebuild.sh`](tools/rebuild.sh) rebuilds the whole history from it, April Fools side builds included, so a version found later can be slotted into its right place.

## Rights

Plazma Burst is made by Eric Gurt. This archive is a fan preservation project, not affiliated with him. The decompiled content is here for reference and preservation only.

Happy hunting!
