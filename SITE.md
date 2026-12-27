# WorldAgent site and demos

[Research site](https://hcplab-sysu.github.io/WorldAgent-Benchmark/) · [中文](https://hcplab-sysu.github.io/WorldAgent-Benchmark/?lang=zh)

The homepage presents the protocols in the [December 2026 preprint](https://arxiv.org/abs/2609.32692v2). The repository README distinguishes this protocol from the original public benchmark. The demonstrations run independently of the evaluation harness.

| Path under `/WorldAgent-Benchmark/` | What opens |
| --- | --- |
| `./` | Research site with the 3D model, the simplified lock experiment, Ebony Manor, methods and results |
| [`?details=astra#astra`](https://hcplab-sysu.github.io/WorldAgent-Benchmark/?details=astra#astra) | The GPT-6.3-Astra row with the four standard metrics expanded |
| [`#manor`](https://hcplab-sysu.github.io/WorldAgent-Benchmark/#manor) | Investigate the hall clock within the research site. |
| `cases/mist-harbor/` | Four chapter entrances, the full replay, walking mode and reader |
| `demos/mist-harbor/` | The Three.js viewer. Add `?mode=walk` or `?mode=read` for the other modes |
| [`cases/ebony-manor/`](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/) | Start the hall clock investigation directly. Jump to [`#download`](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/#download) for the Windows game. |
| `demo/#harbor` | Redirect for existing bookmarks to the 3D replay |

The site opens in English by default. Use `?lang=zh` for Chinese or `?lang=en` for English. On the replay, combine parameters as in `?lang=zh&t=9.286`. The time points to chapter three. The reader requires no WebGL context.

## Investigate the hall clock

Did the switchboard light come on before five? Enter the hall, inspect the clock, switchboard and coat stand, then compare the pianist’s notes with two radio time signals. Correct the clock readings and decide what the witnesses could establish by 17:00. Replay the scene or drag the timeline to check how the light and coat change.

The [standalone investigation](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/) adapts “走在前面的钟” from [Chapter I of the detective campaign 九点钟声](demos/ebony-manor/runtime/manor/novel/ch01.py). The puzzle runs in the browser in [English](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=en) or [Chinese](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh). Its progress stays separate from the Windows game, which includes the full detective campaign and the bilingual story *Echoes in the Snow* (雪夜回响).

The exterior opens with a [render from the game meshes](cases/media/estate.webp), drifting snow and a working dial. Drag the estate or choose **Orbit in 3D** to load the [exterior mesh](cases/ebony-manor/snowbound.mesh). Use the arrow keys to turn and Esc to restore the illustrated view. To rebuild the mesh, install NumPy and run `python model/manor/pack-estate.py` from the repository root.

Section 03 places the estate on the left at desktop widths. Scroll to reveal the winter scene or drag the vertical divider to compare the blue ink architectural study with the finished materials. Both exterior plates use the same camera and geometry. Moving the handle by hand pauses its scroll response. Double-click the handle to resume. With the 3D exterior active, scrolling also turns the camera.

Entering the hall loads a separate WebGL 2 scene on demand. Drag to turn, use the arrow keys with the canvas focused, or press Home to reset the view. The [hall](model/manor/) was modeled separately for the web and uses the game’s [clock](cases/media/clock.glb) and [armchair](cases/media/armchair.glb). The homepage **Compare** control reveals this geometry without its textures. When WebGL is unavailable, the context is lost or data saver is active, the same investigation remains playable with `cases/media/hall-*.webp` views.

On the case page, turn over the pianist’s score to look at the two notes. Select a note to revisit the corresponding object in the hall. The character gallery introduces five members of the cast. The harbor case page has a four-stop illustrated chart. Select a stop to jump to the matching moment in the replay. Both pages use screenshots captured in English, which can be enlarged and browsed with the arrow keys.

## Check the scores

The results section retains the eight DSH rows and the Claude Code row from Table 2. The headline shows GPT-6.3-Astra on Codex for Deduction and Claude-Opus-5.5 on Claude Code for Reconstruction. Each pair of figures comes from the highlighted row below it. Each model uses the same chart. Choose a track and select a row to see its track average, overall average, fresh tokens per case and tool calls per case. Press Escape to collapse the row.

The chart in [results.js](results.js) uses aggregate values for each model. The Codex row uses offline rescoring of the same submissions. Reconstruction v2 aligns unique action signatures within a narrative line and checks delivered rules against actual state changes. Deduction retains the revised checks. Paper rows retain their original scores, so the two protocols are not directly comparable. Use `?details=astra#astra` for Deduction or `?track=reconstruction&details=astra#astra` for Reconstruction. Building the site requires no experiment archive, API key or model call.

## Build locally

Use Python 3.11+ and Node.js 22.18+ (the workflow uses Node 24). The homepage includes its built Three.js library. Only the harbor viewer needs an npm build for a normal site deployment.

```sh
cd demos/mist-harbor
npm ci --ignore-scripts --no-audit --no-fund
npm run check
npm run build
cd ../..
python scripts/build_pages.py
python scripts/preview.py
```

Open [the local preview](http://127.0.0.1:18764/WorldAgent-Benchmark/) or go directly to [Ebony Manor](http://127.0.0.1:18764/WorldAgent-Benchmark/cases/ebony-manor/). To verify the installer before release, pass `--release ../ebony-manor-v3.1.1` to the preview server. It checks the local ZIP against the expected SHA-256 and substitutes only the two download URLs. The static output remains unchanged.

For changes to the homepage 3D scenes, run `npm ci` once at the repository root. Rebuild the relevant bundle and run `python scripts/build_pages.py` again. Include updated bundles with source changes because the Pages job uses the checked-in homepage assets.

| Root command | Source and output |
| --- | --- |
| `npm run build:manor` | Bundles [model/manor/room.js](model/manor/room.js) and its scene modules into `assets/manor-view.js`. [cases/manor.js](cases/manor.js) controls the puzzle, timeline and fallback images. |
| `npm run build:harbor` | Bundles [model/three.js](model/three.js) into `assets/stage.js`. [model/stage.js](model/stage.js) drives the simplified lock illustration made with [Blender](model/harbor.py). |
| `npm run build` | Rebuilds both homepage bundles. The full Mist Harbor viewer has its own build in `demos/mist-harbor/`. |

The build commands leave the pre-rendered WebP files unchanged. Check the hall with and without WebGL after changing the scene.

## GitHub Pages

[pages.yml](.github/workflows/pages.yml) uses GitHub Actions as the Pages source. A push to main, a manual run on main or publication of the matching game release builds the site from main. Sparse checkout skips `benchmark/` and `demos/ebony-manor/`. The [packaging script](scripts/build_pages.py) assembles only the site, selected web media, the legacy redirect and the browser build of Mist Harbor in `_site/`. Only that directory goes to Pages. The native game source, kernel, installer, raw case bundles and local runs stay out of the site. The workflow does not publish a release.

The Windows package is distributed with [GitHub Releases](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github#distributing-large-binaries). Use the release tag `ebony-manor-v3.1.1` with both files from the [release manifest](demos/ebony-manor/docs/release.json).

- `EbonyManor-Native-v3.1.1-Win64.zip` (346,609,972 bytes)
- `EbonyManor-Native-v3.1.1-Win64.zip.sha256`

The workflow runs `python scripts/build_pages.py --check-release`. If the release or either file is missing, the preview remains live and the case page shows release information in place of download links. After attaching assets to an already published release, run the workflow on main again. Under the repository prefix, test the original bookmark, English default, language switching, all four harbor chapters, the clock puzzle on both pages and the download checksum.

## Sources and attribution

| Component | Upstream revision | Integration |
| --- | --- | --- |
| [WorldAgent-site](https://github.com/lin-hongkuan/WorldAgent-site/tree/6fd134b9ccd44492de74d78316238f2befdcb423) | `6fd134b` | Updated the existing matching homepage, preserving its illustration, methods, results and authors. |
| [Mist Harbor](https://github.com/lin-hongkuan/Mist-Harbor/tree/90f6332da3f35bc8ee7e6ae967e38d95739e461a) | `90f6332` | Viewer source and public trajectory. The authoring case and previous provider’s deployment workflow are excluded. The four chapter stills and cover are rendered from this viewer. |
| [Ebony Manor Native](demos/ebony-manor/) | `b04169e` · v3.1.0 | The local v3.1.1 build streamlines the main menu, starts the first investigation offline in one click and adds guidance for the first clock puzzle. The website uses game stills and a miniature hall built for the browser. Internal coordination notes and workstation-specific files are excluded. |

The demo assets retain their original terms. See the [game credits](demos/ebony-manor/licenses/CREDITS.md), [furnishings](demos/ebony-manor/licenses/DECOR.md), [cast](demos/ebony-manor/licenses/CAST.md), [voices](demos/ebony-manor/licenses/CINEMA-VOICE.md) and [Three.js license](assets/THREE-LICENSE.txt). The site includes [DM Sans](assets/fonts/dm-sans-LICENSE.txt) and local Chinese subsets of [Noto Serif SC and Noto Sans SC](assets/fonts/NOTO-LICENSE.txt).
