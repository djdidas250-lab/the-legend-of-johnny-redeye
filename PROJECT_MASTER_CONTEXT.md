# The Legend of Johnny Redeye — Master Project Handoff

> **Purpose:** This file is the durable source of truth for continuing development in a new ChatGPT conversation. Read this document first, then inspect the current repository and GitHub Actions before changing code. Do not rely on conversational recollection where repository state can be verified.
>
> **Last handoff update:** 2026-11-27 (America/Toronto). Repository API timestamps may appear on 2026-11-27 UTC.

## 1. Project identity and repository

- **Game:** The Legend of Johnny Redeye (Android).
- **Repository:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye
- **Repository visibility:** Private.
- **Default branch:** `main`.
- **Engine:** Godot 4.4.1 stable.
- **Renderer:** GL Compatibility (confirmed in `project.godot`; mobile also GL Compatibility).
- **Viewport:** 960 × 540; stretch mode `canvas_items`, aspect `expand`.
- **Build workflow:** `.github/workflows/build-android.yml`.
- **Main scene:** `scenes/main.tscn`.
- **Main gameplay script:** `scripts/main.gd`.
- **Atmosphere script:** `scripts/environmental_atmosphere.gd`.
- **Gameplay smoke test:** `tests/gameplay_smoke_test.gd`.
- **Visual capture test:** `tests/atmosphere_visual_capture.gd`.

The repository is the source of truth for code and current status. Inspect the current commit, workflow runs, release assets, and relevant files before claiming any build or feature status.

## 2. User's non-negotiable workflow requirements

1. The user tests **Android APKs**, not HTML builds.
2. When an APK is ready, provide a **direct APK download link**, not merely the GitHub Actions page.
3. Do not ask the user to upload screenshots, images, videos, ZIP files, or any other media for visual debugging. The user explicitly requires all visual inspection/testing to be done on the assistant/development side.
4. Do not claim to have visually inspected a game frame unless the rendered frame was actually retrieved and inspected. A passing compile, source-code inspection, or smoke test is not proof of visual quality.
5. Do not guess at visual appearance from shader code. Build a working automated rendered-frame capture/retrieval/inspection loop and use it iteratively.
6. Preserve existing working gameplay, original artwork, character/enemy/boss sprites and animations, music, sound effects, pickup behavior, collision, progression, and UI unless the user explicitly requests a change.
7. Avoid unrelated edits and avoid speculative multi-change batches. Diagnose failures from logs and make the smallest safe correction.
8. Keep Android performance smooth. Prefer efficient effects and verify performance where feasible.
9. The user wants direct progress and minimal back-and-forth. Do not ask them to repeat known requirements.
10. Never state a build passed until the latest relevant workflow run is confirmed completed with success and the APK artifact/release is verified.

## 3. Game design and established gameplay context

- Style: River City Ransom / NES-inspired side-scrolling action beat-'em-up; **no RPG systems**.
- Current project identity is Johnny Redeye. The older project name was The Legend of Dorval. The user wanted the clean Johnny Redeye project free of obsolete Dorval branding/references where safe, while retaining the working baseline's functionality and assets. Some legacy internal filenames, save keys, package identifiers, or archive names may remain; do not rename these casually because they may be referenced by code, tests, or existing installs.
- User's historical known-good starting baseline was build 1.0.0.7 / old APK 1007 on the user's phone. User is comfortable with fresh installs and does not require save/update continuity.
- Main route: Newleaf → McRae → Leaside Drive (sometimes written Leeside in conversation) → Woodlawn Park.
- Current story/Stage 1 destination includes Woodlawn Park.
- The player is David/Johnny Redeye as represented by the game's current sprite assets. Preserve existing sprite art and animations.
- HUD: five solid red heart cells, emptying with damage; three lives in current gameplay logic (smoke test checks fresh game has 3 lives and 5 heart cells).
- Mission select and title art are supplied project assets; do not crop, redraw, substitute, or change without explicit instruction.
- Existing title screen has supplied full-screen artwork and invisible button hitboxes; current smoke test checks their placement and visual glow materials. Do not disturb.
- Three save slots and route progression/checkpoints are covered by extensive gameplay smoke tests.
- Newleaf has a slingshot pickup; pickup popup was rebuilt to match the other item/power-up popups. The actual slingshot image was retained, and its checkerboard background was removed so the image sits against the same black background as the rest of the pickup box. User tested and confirmed the redesigned popup appears as intended after earlier build.
- Pickup sounds/behaviour should be preserved. User previously added a long-sniff sound when closing a pickup popup, followed by the original close-click sound; tested working.
- McRae mini-boss sequence and music/dialogue ducking have been implemented historically.
- Final boss Matt-ijuana at Woodlawn Park has three phases: human form, giant burning joint form, and final monster-joint form with fire breath. User supplied sprite sheets and soundtrack. Preserve sequence/animation timing and audio.
- Davy Jones boss sequence/assets/audio also exist in current code/tests, including human and octopus phases. The smoke test checks assets, encounter triggers, health/phase logic, dialogue audio, and music restoration. Do not remove these systems or casually rename their files.

## 4. Asset and gameplay preservation constraints

- Do not replace original street/background artwork.
- Do not modify player, enemy, mini-boss, or boss artwork/animations.
- Do not modify title or mission-select art.
- Do not change music or sound effects.
- Do not change collision, route boundaries, gameplay balance, save progression, pickups, or popup behaviour unless explicitly requested.
- Environmental effects must affect scenery only, never the player, regular enemies, bosses, pickups, or UI.
- In particular, preserve the black slingshot pickup popup background and transparent slingshot image.

## 5. Environmental overhaul — current priority

The user wants the streets to feel like a genuinely immersive, eerie, abandoned dark-carnival / survival-horror world at night. Their feedback:
- The first global darkening/overlay treatment looked cheap and was rejected.
- A later layered lighting pass was described by the user as “a million times better” and “night and day” compared with the earlier attempt. This is the direction to retain and improve.
- Fog in subsequent builds still looked blotchy/blocky, with faint pixel-like patches; earlier white floating dots did not read as fog and should not return as generic dust.
- The user wants fog to be clearly visible, smooth, soft-edged, dimensional, naturally moving and present in the scene—not just a faint haze, a few pixels, or a repeating overlay.
- Environmental lighting can be pushed somewhat darker/more convincingly nighttime, because characters and pickups are now intended to be excluded from the scenery treatment.
- User prioritizes high-quality graphics but also insists Android performance remain smooth.

### Existing implementation (verify current code before edits)

- `scripts/environmental_atmosphere.gd` defines:
  - `BACKGROUND_NIGHT_GRADE_SHADER`: separate treatment for sky, foliage, ground/buildings, horizon haze and warm practical details.
  - `FOG_SHADER`: current code uses continuous low-frequency sine/cosine wave fields (not value/cellular noise), soft body/edge masks, and density modulation.
  - Three `DriftingFogDepth_*` Sprite2D banks with separate speeds, opacity, scale and offsets.
  - `PointLight2D` localized lighting and light masks.
  - `LightOccluder2D` tree-canopy shadow elements.
  - Windblown leaves in park mode.
- `project.godot` confirms Godot 4.4 / GL Compatibility. Be careful to use shader features supported by Godot CanvasItem shaders and the GL Compatibility renderer.
- `tests/gameplay_smoke_test.gd` asserts atmosphere script components and character-light-mask isolation. Update tests only to reflect intentional implementation changes, never merely to silence failures.
- Main script smoke test checks player/enemy/boss isolation (light masks), no global `CanvasModulate` overlay, and other gameplay invariants.

### Required visual target

- Continuous, smooth, broad mist banks with soft feathered edges and convincing depth.
- Natural rolling/lateral motion at distinct speeds/depths.
- Visible enough to read as fog at normal phone viewing size, but not so opaque that gameplay is obscured.
- Avoid blocky/cellular noise, hard density thresholds, pixelated patches, white speckle particles, obvious tiled/repeating patterns, or simply tinting the entire screen.
- Fog should sit naturally around road/sidewalk/ground and distant scenery as appropriate to each street; tune per area rather than forcing identical profiles everywhere.
- Lighting/shadows should add depth and localized illumination, not just darken the whole image.
- Player, enemies, bosses, pickups and UI remain crisp, original-colour, and outside environment effects.

## 6. Automated visual QA — critical status and next work

The user explicitly requires that visual QA be done without them sending any screenshots or files.

### Current capture script

`tests/atmosphere_visual_capture.gd` was added to:
1. Instantiate the real `scenes/main.tscn`.
2. Call the actual gameplay-start method for a Newleaf street session.
3. Wait for rendered frames.
4. Capture two frames at different elapsed times.
5. Resize frames to 640×360 and print JPEG bytes as Base64 between markers:
   - `ATMOSPHERE_FRAME_BEGIN_00` / `ATMOSPHERE_FRAME_END_00`
   - `ATMOSPHERE_FRAME_BEGIN_01` / `ATMOSPHERE_FRAME_END_01`
   - completion marker `ATMOSPHERE_VISUAL_CAPTURE_COMPLETE`.

### Current workflow integration and known weakness

`.github/workflows/build-android.yml` includes a step named **Render and capture live atmosphere animation** that installs `xvfb` and Mesa software GL, then launches Godot with the visual-capture script. However, inspect this step carefully:
- It pipes output to `tee atmosphere-capture.log`.
- The `grep -q "ATMOSPHERE_VISUAL_CAPTURE_COMPLETE" ... || true` currently makes the completion-marker check non-fatal.
- The capture step currently does not upload a dedicated screenshot artifact.
- Base64 frames in Actions logs are not yet a robust visual retrieval workflow.
- Therefore, do **not** claim the automated visual inspection pipeline is fully working until the frames are actually retrieved and visually inspected by the assistant.

### Next technical task

Make a reliable end-to-end screenshot feedback pipeline:
1. Ensure Godot launches under Xvfb/Mesa in a real rendered mode with the game's actual main scene and active Newleaf gameplay.
2. Confirm the capture script reaches gameplay correctly; verify the `_start_game` signature and invocation against `scripts/main.gd` (script currently calls `game.call("_start_game", 320.0, 475.0)`; check this is valid).
3. Ensure screenshots show the actual fog and scenery at useful resolution. Capture multiple times across the animation and preferably more than one relevant location (Newleaf and Woodlawn Park).
4. Save PNG/JPEG files to a known build directory.
5. Upload them as a GitHub Actions artifact with a short retention period (e.g. 3 days) and make retrieval possible through available GitHub tools. If artifact binary download is unavailable, add a safe route to expose manageable image bytes through logs and retrieve/decode them; don't assume that writing Base64 to logs means the model has actually inspected it.
6. Make capture failure fatal: use `set -o pipefail`, fail if the completion marker is absent, and verify expected image count and nonzero sizes.
7. Retrieve actual frames into the assistant's working environment and visually inspect them (use image display/vision). Compare frames at different times and inspect pixelation/edge softness, density, movement and character masking.
8. Only then make visual adjustments based on evidence. Repeat capture → inspect → adjust until the effect genuinely looks like fog.
9. Keep the visual QA job's failure diagnostics separate from APK export and ensure the workflow is reliable. Do not publish an APK if the relevant build/test steps fail.

Do not invent that a screenshot was seen. Do not tell the user the fog looks improved based only on code. The user expects the assistant to do the actual visual inspection itself.

## 7. Build/release workflow and verified current state

- Android build workflow: `.github/workflows/build-android.yml`.
- It sets up Java 17, Godot 4.4.1 stable and export templates, Android SDK build-tools 34.0.0 / platform android-34, imports resources, validates scripts, runs startup and gameplay smoke tests, exports an APK, verifies APK ZIP/signature/package/launcher, and publishes the APK to the rolling prerelease GitHub Release tag `android-latest`.
- Direct APK URL pattern (only use after confirming release asset exists and has current expected commit): https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- The release is rolling/overwritten by successful workflow runs; older build numbers may not remain available from that same URL. Confirm the release asset's timestamp/commit before claiming it corresponds to a particular build.
- The repository workflow has a concurrency group `android-apk-build` with cancel-in-progress true; rapid commits can cancel earlier runs.
- The project contains a stable Android debug keystore cache.
- Workflow also generates/publishes Davy Jones and Matt-ijuana animation previews as release assets.
- Historical user-facing APKs mentioned in recent conversation: Build #99/#100, then builds described as #133 and #143. Do not assume those labels correspond to current release asset without checking.
- **Previous verified workflow state (2026-11-26 06:24 UTC):** run ID `45767558036`, commit `64e5eea6753a06ca6f19df108e615818789c6cc7`, status completed, conclusion **success**. This is historical and is superseded as the latest user-tested checkpoint by section 16 below.
- Historical previous assistant messages sometimes claimed green builds/APK sizes without verifiable evidence. Trust live repository/API data over those messages.

## 8. Latest known failure/diagnostic notes

- Build #131 had a GDScript indentation parse error in `tests/gameplay_smoke_test.gd`; an extra indentation level caused “Expected statement, found Indent”. It was reportedly corrected.
- Other previous failure reports include unsupported Godot particle properties and a stale audio filename assertion. Verify current logs and code rather than assuming those are still present.
- Earlier build notes in this document are historical. Section 16 is the authoritative current checkpoint for the Matt-ijuana encounter and ending.

## 9. Current immediate task list (ordered)

1. Preserve the user-tested Build #295 checkpoint recorded in section 16. Do not make gameplay, asset, audio, dialogue-panel or visual changes unless the user explicitly asks.
2. The only visual refinement the user has identified for later work is removing the grey/dark vertical side bars from the Woodlawn Park boss-defeat artwork so it reaches the full left and right screen edges. The user explicitly said the dialogue popup must remain exactly as it appears in the verified checkpoint. Do not start this visual refinement until the user asks to resume it.
3. Before future code changes, verify the current source branch head, latest Android workflow run and APK release asset.
4. Preserve all working Stage One gameplay, boss phases, audio handoffs, cutscenes, maps and mission progression.
5. Do not begin Stage Two prematurely. When the user says Stage One is complete, reuse the established systems for Stage Two's map, mission select and unlockable streets.
6. Update this handoff document after meaningful milestones, including commit SHA, workflow run/status, test outcomes and APK details.

## 10. How to resume in a new conversation

User can say:

> Continue The Legend of Johnny Redeye. Read `PROJECT_MASTER_CONTEXT.md` in the private GitHub repository `djdidas250-lab/the-legend-of-johnny-redeye` on `main`. The current user-tested checkpoint is Build #295, commit `b3447f4e65c5daa241a62ba2dba4cd782d43f931`, workflow run `45931009594`. Start from branch `rollback/verified-boss-defeat-cutscene-build-295`. The Matt-ijuana boss fight and boss-defeat cutscene were confirmed working by the user on a fresh New Game. Do not change the dialogue popup; the only later visual request is to remove the side bars from the ending artwork, but wait until I ask to do that. Verify live GitHub state before any edits.

Start by fetching this document and checking live GitHub state. Never ask the user to restate the project history or send screenshots.

## 11. Stage One mission-start briefing redesign (2026-11-26)

The user confirmed the current development focus is completing Stage One's core mechanics. Future stages will have their own map/mission-select screens, unlockable streets and mission-start briefings, but should reuse the same design system as Stage One. Keep future-stage extensibility in mind without prematurely building Stage Two.

### Implemented on main
- Commit `b7c7b63c3cc257d8930daa93e0a6a8b1f2675492`: redesigned `_show_stage_one_splash()` in `scripts/main.gd`.
- Commit `8c1eb995c2dcdb427a0d8979bb8c8369ee23153e`: updated `tests/gameplay_smoke_test.gd` for the new layout.
- Retained the original supplied John's House background texture `images/image_a06e5bc7.jpg`.
- Replaced the old thin white frame, separate full-width header/footer strips, red underline and simulated button with a full-screen aspect-covered background plus the same dark `#08070c` / crimson `#b10e2d` rounded panel treatment used by later transition briefings.
- Applied `ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material()` to the house background so it receives the same nighttime grade and subtle drifting mist treatment as transition artwork. The overlay panel and UI are not shaded.
- Added reusable `_create_transition_briefing_panel(...)` to supply stage title, objective, prompt and action while keeping the shared panel/typography/button styling. Future stages should use this helper rather than inventing a different briefing design.
- Preserved Stage One title, objective, mission-start action and the game-start click sound. The visible Begin Mission button now handles its own press and audio sequence.
- Smoke tests now check the original house asset, atmospheric ShaderMaterial, shared panel styling, copy, visible functional button and reusable helper.

### Verification status

- The redesign and its smoke tests are included in the verified Android workflow run `45767558036` (commit `64e5eea6753a06ca6f19df108e615818789c6cc7`), which completed successfully.
- The full run passed Godot validation, startup/gameplay smoke tests, four-cutscene atmosphere capture, Android APK export, package verification and signature verification.
- The Stage One briefing redesign is an approved, verified reusable baseline for later stages.
- No Stage Two content or map has been implemented. This change only establishes a reusable Stage briefing layout for later use.

## 12. Title screen artwork and animated atmosphere (2026-11-26)

### User-supplied artwork

- The user added `images/file_000000005268822f8114c8d6d185d9e5.png` to the repository. Its GitHub blob SHA at retrieval was `b19aba931143ac0ad5f2fbcac83c13c4eb5441ee`.
- This is now the active `TITLE_IMAGE` in `scripts/main.gd`; the previous title JPEG remains in the repository but is no longer the active title artwork.
- The new artwork's imported dimensions are `1672 x 941` (source aspect ratio approximately `1.776833`, effectively 16:9).
- The image was retrieved and inspected directly from GitHub workflow output; the user was not asked to re-upload it.

### Implemented on main

- Commit `64e5eea6753a06ca6f19df108e615818789c6cc7`: install the new PNG as the active title image, preserve its aspect ratio, and add animated title atmosphere.
- Main title artwork is aspect-fitted to the actual game canvas. A darkened, blurred extension of the same artwork fills unused edges so the display has no black bars, while the main image is not stretched or cropped.
- Existing title menu actions and label hit areas are preserved and the invisible hitboxes are recalculated relative to the aspect-fitted artwork, keeping them aligned on different screen ratios.
- Added a subtle procedural drifting-haze pass, animated moon/carnival/ground light spill, soft rising ember particles, and drifting smoke particles.
- Retained and applied the existing localized animated sword glow and fire-ring glow, plus the gold title-letter glow, to the new artwork texture.
- The title-screen particle effects are decorative only; they do not alter gameplay entities or mission flow.
- Temporary GitHub Actions image-preview code and its Pillow installation were removed from `.github/workflows/export-stage-assets.yml` after the artwork was inspected.

### Verification

- Commits during implementation included `1c9cb5e1e59d9dedee2098c5deccdecc497b61a5` (CPU particle ramp type fix), `d15e533326c72e5f004bdd791b7d98594e48b98c` (smoke-test viewport type fix), `51d0435578d1a9e8d6b0d329056535a21e97eb63` (temporary layout diagnostics), `b0cc9b298302c495b74d7defbaeee7e0724352ea` (compare against game canvas bounds), and `64e5eea6753a06ca6f19df108e615818789c6cc7` (ensure TextureRect respects aspect-fitted bounds).
- Earlier failed runs were used to identify and fix the CPU particle ramp type and a TextureRect sizing issue. Do not describe those intermediate runs as successful.
- Run `45767558036` completed successfully with all 20 build/export steps successful, including Godot script validation, startup and gameplay smoke tests, four-cutscene visual capture, Android APK export, package verification and signature verification.
- No claim has been made that the user has personally tested this APK on-device.

## 13. Recovery checkpoint — build #244 restored (2026-11-26)

This section is historical and is superseded by the later Stage One and Build #295 checkpoint notes.

### Historical rollback point
- User explicitly selected **Android build #244** as the last successful build containing all desired changes before work began on the first-level opening audio.
- Build #244 GitHub Actions run: `45875852901`.
- Run result: **completed / success**.
- Build #244 source commit: `58948db0cf3ad58035618551dc3f4dd8ce51e3c6`.
- Commit message: "Attach mission select atmosphere directly to map image".
- This was the starting point for later work, not the current checkpoint.
- The later first-level opening-audio implementation was intentionally excluded at the time. Do not reintroduce it unless the user asks again.

## 14. Stage One opening cutscene after Start Mission (2026-11-26)

This section records the Stage One opening cutscene implementation. Its verified/user-approved status is retained; later notes describe the more recent final-boss ending work.

### User-approved behaviour and exact dialogue

- Trigger: pressing **Start Mission** on the Stage 1 — John's House briefing screen.
- Show the original image from `images/cutscene stage 1.zip` and start its accompanying MP3 at the same time.
- A top-of-screen dialogue popup uses the established dark panel / crimson border / glow treatment used by the mini-boss and final-boss dialogue sequences.
- The popup text is exactly the user's supplied line:
  > Welland's a sweaty demon orgy and the big top's burning—so clench up, cocksuckers, because I'm turning this whole circus into a fucking bloodbath.
- Keep the image and popup visible while the voice track plays.
- Start Level 1 only from the audio player's actual finished signal. Do not replace this with a timer or estimated duration.
- This cutscene is only on the Stage 1 — John's House Start Mission path. Do not trigger it on checkpoints, other missions, or boss encounters.

### Source archive and assets

- Source archive: `images/cutscene stage 1.zip`.
- Workflow extracts the archive before Godot resource import into `images/stage1_cutscene/`.
- Archive contains:
  - `cutscene stage 1.jpeg` — 1584 × 672, original artwork preserved.
  - `John game intro.mp3` — verified by ffprobe at **8.908 seconds**.
- The original ZIP remains the source asset; no image or audio substitution was made.

### Implementation and verification

- Final verified source commit: `ef3656cf549529465ff4ae718c9c8170305b0618`.
- The Stage One Start Mission path displays the complete original image with aspect preservation and starts the supplied voice track. Level 1 begins only on the audio player's actual finished signal.
- The final verified Android workflow was **#271**, run ID `45913845352`, completed successfully. It passed Godot validation, startup/gameplay smoke tests, rendered visual capture, Android APK export, package verification and signature verification.
- The user subsequently tested the APK and explicitly confirmed: **"Looks great, everything works as it should."**
- Preserve this cutscene exactly unless the user explicitly requests a change.

## 15. Historical next-feature note

The original next-feature note after build #271 was to create a post-final-boss Woodlawn Park scene. That work has since been completed and is recorded in section 16. Do not treat the older “details not specified” instruction as current.

## 16. User-tested checkpoint — Matt-ijuana boss and boss-defeat cutscene (Build #295)

**This is the authoritative current checkpoint. It supersedes earlier rollback/build/current-task notes in this document. Do not use Build #271 or #244 as the current rollback point.**

### Exact source checkpoint

- **Android build:** #295.
- **GitHub Actions run ID:** `45931009594`.
- **Workflow result:** completed / success.
- **Exact source commit:** `b3447f4e65c5daa241a62ba2dba4cd782d43f931`.
- **Checkpoint branch created from that exact commit:** `rollback/verified-boss-defeat-cutscene-build-295`.
- Branch creation was confirmed successful. The branch was created at the exact commit above; no gameplay or visual source files were changed when it was created.
- GitHub Actions run: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/45931009594

### User's functional test result

- On a fresh **New Game**, the user reached Woodlawn Park and confirmed that the **Matt-ijuana boss fight and the boss-defeat cutscene both work**.
- The user had previously seen the boss missing when resuming from a Continue save. That save already had the boss defeated; the user then tested a fresh New Game and confirmed the boss encounter and defeat cutscene are present. Do not “fix” or rewrite the encounter based on the old Continue-save observation.
- Preserve the Matt-ijuana entrance safeguard, three boss phases, attack/transform sequence, defeat handoff, cutscene audio, and return to Mission Select exactly as they are in this checkpoint.
- This is the last checkpoint the user personally confirmed as functionally working. A green workflow alone is not a substitute for this user test.

### Verified APK

- Rolling release asset: `TheLegendOfJohnnyRedeye.apk` under release tag `android-latest`.
- APK asset size confirmed: **140,916,132 bytes**.
- Release metadata was checked and explicitly identifies source commit `b3447f4e65c5daa241a62ba2dba4cd782d43f931`; it reports APK export, package check and signature verification by the workflow.
- Direct APK URL: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- Do not assume this rolling URL continues to serve Build #295 after a later successful workflow overwrites it. Verify release metadata and commit before sharing it again.
- No new Android build was run after creating the rollback branch. The branch creation itself did not trigger a build.

### Remaining visual request — do not implement until explicitly asked

- The user subsequently clarified that the victory/boss-defeat dialogue popup must remain **exactly as it appears in Build #295**, matching the established popup used on the other cutscene screens.
- The only requested visual adjustment is to remove the grey/dark vertical bars at the left and right of the boss-defeat artwork so the image reaches the full screen width.
- Do not change the popup's size, height, width, position, font, padding, style, text layout or any other property.
- Preserve the artwork proportions as much as possible. The established cinematic look is nighttime, dark/cool-toned with matching fog/haze; embers and sparks remain separate animated overlays. Do not blur or distort the source artwork.
- The user has now said they only want the project master file updated so the current state is preserved. **Do not begin the side-bar visual edit or make any game-code changes unless they explicitly ask to resume.**

### Failed attempts after the checkpoint

- Later attempts Build #297 and #299 failed. They are not the checkpoint and must not replace Build #295.
- Do not describe those failed builds as successful or use their source as the starting point.
- Do not assume the later dialogue-box/image-layout experiments are safe. Start future work from the exact Build #295 checkpoint branch above.

### Resume instructions

1. Read this master file first.
2. Verify the live GitHub refs and release metadata. Use `rollback/verified-boss-defeat-cutscene-build-295` as the source branch for any future work on this feature.
3. Preserve Build #295's working Matt-ijuana encounter and boss-defeat cutscene.
4. Make no changes until the user explicitly requests the next task. If the user later resumes the visual refinement, change only the artwork's left/right fill; leave the dialogue popup untouched.

## 17. User-approved victory artwork full-screen fit — Build #307 (2026-11-27)

**This section supersedes the remaining visual-request and “do not implement” notes in sections 9, 10, and 16. The requested image-fit change is complete and the user has tested and approved it.**

### User request and confirmation

- The user explicitly chose to retain the existing Woodlawn Park / Matt-ijuana boss-defeat artwork; no replacement image was supplied or used.
- The only requested visual change was to remove the black/dark vertical bars at the left and right edges by fitting the existing artwork to the full game viewport.
- The dialogue popup/context box was to remain exactly as it was on the other cutscene screens. Its dimensions, position, typography, padding, styling and text layout were not to be changed.
- The implementation uses proportional cover fitting on the actual boss-defeat artwork node, so the viewport is covered without distorting the image. Any crop is a consequence of cover fitting; do not change this without a new request.
- The user installed and tested the resulting APK and explicitly confirmed: **“Okay, perfect. Looks great.”**
- This is now the approved appearance. Do not revisit or alter the victory artwork fit or dialogue popup unless the user explicitly asks.

### Exact source and successful build

- **Android build:** #307.
- **GitHub Actions run ID:** `45939817704`.
- **Workflow:** `.github/workflows/build-android.yml`.
- **Run status/conclusion:** completed / success.
- **Exact source commit:** `482954eef2b61ea7103330f429a29c24e956cede`.
- **Source branch:** `build/boss-defeat-fullscreen-fit`.
- **Commit message:** `Fix victory cutscene smoke test assertion`.
- **Workflow run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/45939817704
- The Android export job completed successfully. The workflow produced and published the APK to the rolling prerelease release tag `android-latest`.
- The successful workflow also published visual-QA/source-frame artifacts; do not claim that the assistant independently visually inspected those frames unless actually retrieved and inspected.

### APK release asset verified

- **Asset:** `TheLegendOfJohnnyRedeye.apk`.
- **Size:** 141,026,724 bytes (about 141 MB).
- **SHA-256:** `f7197127796563a31014343b8f97454edb3483e7f1416d4ecfbcf74f0af400c2`.
- **Release tag:** `android-latest`.
- **Direct APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- The release asset metadata was checked after Build #307 and showed the asset updated at 2026-11-27 04:29:03 UTC. This is the rolling URL; always verify its current metadata before reusing it for a later build.

### Scope and preservation

- The user-approved change is limited to the boss-defeat artwork's viewport fitting.- The existing dialogue popup is unchanged.
- Preserve the working Matt-ijuana boss fight, all three phases, defeat transition, cutscene audio, nighttime grade, fog, embers/sparks and return to Mission Select.
- Do not treat the correction to `tests/gameplay_smoke_test.gd` as a gameplay change. The test assertion was corrected so the smoke test checks the intended victory-cutscene behavior and full-screen cover setting.
- Do not roll back to Build #295 for future work by default: Build #307 is now the user's approved tested state and supersedes it as the current checkpoint. If a future task requires rollback, first establish which exact checkpoint the user wants.

### Resume instructions

1. Read this master file first and verify live GitHub state.
2. Current user-approved checkpoint is Build #307, commit `482954eef2b61ea7103330f429a29c24e956cede`, workflow run `45939817704`.
3. Preserve the victory artwork's full-screen cover fit and the unchanged dialogue popup.
4. Make no changes to the finished boss encounter or victory cutscene unless the user explicitly requests them.


## 18. Post-boss victory restoration and phone cinematic — Build #322 (2026-11-27)

**This is the latest verified source/build checkpoint. It supersedes Build #307 as the latest compiled implementation, but the user has not yet reported on-device testing of Build #322. Build #307 remains the last earlier user-tested checkpoint.**

### Exact source and workflow result

- **Android build:** #322.
- **GitHub Actions run ID:** `45977757095`.
- **Workflow:** `.github/workflows/build-android.yml`.
- **Run status/conclusion:** completed / success (green).
- **Source branch:** `feature/post-boss-phone-cinematic`.
- **Exact source commit:** `11f5434a9ee26be063aae32d350fed332ede919f`.
- **Commit message:** `Test restored victory sequence and animated phone scene atmosphere`.
- **Workflow run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/45977757095
- Build #322 is the current feature branch head verified for this milestone. Do not assume it has been merged into `main`; keep the feature branch as the source of truth for these latest changes until the user explicitly approves a merge or another branch strategy.
- The build completed successfully and the rolling release metadata states that the APK was exported, package-checked and signature-verified by the workflow.

### APK asset verified

- **Asset:** `TheLegendOfJohnnyRedeye.apk`.
- **Size:** 147,385,342 bytes (about 147.4 MB).
- **SHA-256:** `e6b627a63e5a93bf1829cb6121b50c46ba1cdcb5dfe5511834ebb4f33f99bc85`.
- **Release tag:** `android-latest`.
- **Direct APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- Release metadata was checked after Build #322 and showed the APK uploaded/updated at 2026-11-27 09:59:50–09:59:56 UTC. This is a rolling release URL; verify its current asset metadata and commit before sharing it again.

### Restored Matt-ijuana victory presentation

The user reported that the earlier Build #319 phone-cinematic APK had lost the original boss-victory presentation. Investigation identified that the new `_finish_mattijuana_encounter()` path bypassed the original victory function and launched the phone cinematic directly.

Build #322 restores the original Build #307 victory presentation and changes the handoff so the full spoken victory presentation completes before the phone cinematic begins.

- Restored constants:
  - `MATTIJUANA_VICTORY_IMAGE` → `res://images/Gemini_Generated_Image_d35sdld35sdld35s.jpeg`.
  - `MATTIJUANA_VICTORY_AUDIO` → `res://images/junkie bitch.mp3`.
  - `MATTIJUANA_VICTORY_DIALOGUE` → the original Johnny mocking dialogue string retained from Build #307.
- Restored the complete `_show_mattijuana_victory_cutscene()` implementation from Build #307, including the original victory artwork, dark nighttime presentation, separate atmospheric treatment, drifting fog, rising embers, ground smoke, dialogue panel and original voice audio.
- `_finish_mattijuana_encounter()` now marks the boss defeated, stops music, frees the boss/health bar, awaits `_show_mattijuana_victory_cutscene()`, checks that the game is still active/in-tree, and only then awaits `_play_post_boss_phone_cinematic()` before returning to Mission Select.
- The victory function awaits the voice player's actual `finished` signal. The phone cinematic therefore must not begin before the victory dialogue/audio completes.
- Preserve the original victory image, dialogue, voice track, and presentation unless the user explicitly asks for a change.

### Phone cinematic sequence and visual treatment

Assets are in `images/john_gil_cinematic/` (extracted from the user's `John and Gil.zip` archive):
- `scene 1.jpeg`: Johnny alone at the burning carnival, holding the phone.
- `scene 2.jpeg`: split-screen with Gil on the left and Johnny on the right.
- Audio tracks: `1 ringing phone.mp3`, `2 Gil phone answer.mp3`, `3 Johnny Phone.mp3`, `4 Gil Phone.mp3`.

Expected sequence:
1. Matt-ijuana is defeated.
2. Original victory artwork and mocking dialogue/voice play in full.
3. After the actual victory voice-finished signal, fade into Johnny's solo carnival phone image.
4. Play the phone ringing track.
5. Fade into the split-screen image.
6. Play Gil's answer, then alternate speaker focus and play Johnny's and Gil's respective dialogue tracks.
7. Fade out and return to Mission Select.

Visual/audio implementation:
- First solo Johnny carnival scene now has a separate animated `JohnnyCarnivalRollingFog` shader layer, plus separate rising ember particles. Artwork itself remains unmodified.
- Gil's bedroom smoke and Johnny's embers remain separate atmosphere overlays.
- Split-screen speaker focus dims the inactive half; the helper now targets alpha **0.52** (previously 0.28), with a smooth 0.55-second transition. The inactive half remains sharp; no blur is applied.
- Gil speaking emphasizes the left half; Johnny speaking emphasizes the right half. Preserve the supplied artwork and audio assets.
- Existing phone cinematic function and helpers remain in place. Keep artwork fullscreen with the established aspect-cover treatment; do not distort the source image.

### Changes and smoke-test coverage in Build #322

- Commit `84bf30d2501651c342da7db3598753d535e30315`: restored victory constants/function and sequential victory-to-phone handoff.
- Commit `fe0c84c9693de587d3df83d57bfe4da5a9ea6eb3`: increased inactive-speaker dimming target to 0.52.
- Commit `11f5434a9ee26be063aae32d350fed332ede919f`: extended `tests/gameplay_smoke_test.gd` assertions for restored victory function/assets/dialogue, rolling fog layer, phone sequence helpers and speaker-focus target.
- Build #322 completed successfully on the exact source commit above.

### User test status and next steps

- The user has said that everything is looking pretty great and requested this master-file update after Build #322 showed a green check.
- **Do not claim the user has tested Build #322 on-device yet.** The user has not reported that test result in this handoff.
- The direct APK was provided to the user for testing. Wait for their feedback before making further changes.
- Do not push more code, adjust the victory sequence, change the phone cinematic, or merge the feature branch without an explicit request.
- Keep Build #307 (commit `482954eef2b61ea7103330f429a29c24e956cede`) recorded as the earlier user-tested baseline. Build #322 is the latest verified compiled checkpoint, not yet user-verified.
- When resuming, read this master file, inspect the live feature branch and latest workflow/release metadata, and preserve the current Build #322 implementation as the starting point unless the user requests otherwise.


## 19. Opening and victory cutscene full-screen fit — Build #326 (2026-11-27)

**This is the latest user-tested and approved checkpoint.** The user installed and tested the Build #326 APK after the two remaining cinematic images were adjusted, then confirmed: **“Everything looks perfect.”**

### User request and approved result

- The user identified grey/dark vertical side bars on two images:
  1. The Stage One opening cutscene image showing Johnny holding the flaming sword in the first-person/POV composition, before Level 1.
  2. The Matt-ijuana boss-victory artwork showing Johnny standing with a foot on the defeated boss.
- The user confirmed the bars also appeared on a fresh **New Game**, so the issue was not specific to Continue Game or an existing save.
- The user wanted the existing artwork fitted to the screen from left edge to right edge, rather than centered with uncovered margins.
- The final implementation sets the two target image TextureRects to Godot's `TextureRect.STRETCH_KEEP_ASPECT_COVERED`. This fills the viewport proportionally without stretching/distorting the image. Some edge cropping is inherent to aspect-cover when source and viewport aspect ratios differ.
- No duplicate/blurred background image was added. The artwork remains a single foreground image using direct aspect-cover fitting.
- The user tested the resulting APK and confirmed both scenes now look perfect.
- The previously approved victory dialogue popup remains unchanged. Do not adjust its size, placement, typography, padding, style, text or layout.
- Do not change the original artwork, dialogue/audio, phone cinematic, boss encounter, gameplay, maps, collisions, pickups or other presentation elements unless explicitly requested.

### Exact source and successful Android build

- **Android build:** #326.
- **GitHub Actions run ID:** `45983614072`.
- **Workflow:** `.github/workflows/build-android.yml`.
- **Run status/conclusion:** completed / success.
- **Source branch:** `fix/cinematic-aspect-cover`.
- **Exact source commit:** `d8e26ae7f4b94b0687b40434b24a2c13db208fff`.
- **Commit message:** `Run Android verification for aspect-cover cinematic fix`.
- **Workflow run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/45983614072
- The run completed successfully. The source branch head was independently checked and matches the workflow's exact head commit.
- This feature branch is the current source checkpoint for the latest implementation. Do not assume it has been merged into `main`; this master-file handoff update is being committed to `main` separately.

### APK release asset verified

- **Asset:** `TheLegendOfJohnnyRedeye.apk`.
- **Size:** 147,487,742 bytes (about 147.5 MB).
- **SHA-256:** `554d271885c5983a782adcc574f5fdb886db21157a95dd9c866481edb0668b92`.
- **Release tag:** `android-latest`.
- **Direct APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- The APK release asset was verified after the successful Build #326 workflow. This is a rolling release URL; verify its metadata and source commit before reusing it for any later build.

### Current checkpoint and resume instructions

1. **Current user-tested checkpoint:** Build #326, source commit `d8e26ae7f4b94b0687b40434b24a2c13db208fff`, branch `fix/cinematic-aspect-cover`, workflow run `45983614072`.
2. The user has tested and approved the full-screen fit of both the Stage One opening cutscene image and Matt-ijuana victory artwork.
3. Preserve the approved aspect-cover fit and the unchanged victory dialogue popup.
4. Build #322's restored victory-to-phone-cinematic sequence remains part of the recent implementation history; preserve the full victory presentation and phone sequence.
5. Do not begin another feature, merge branches, or modify game code until the user gives the next instruction.
6. Before future code changes, inspect live GitHub branch heads, workflow results and release metadata. Start from the latest user-approved source checkpoint unless the user explicitly chooses another baseline.

## 20. Stage Select screen and next visual refinement — Build #351 (2026-11-27)

**Build #351 is the current user-tested Stage Select implementation checkpoint.** It is on the feature branch `build/stage-select-menu`; do not assume the Stage Select code has been merged into `main`.

### Implemented Stage Select flow

- **Android build:** #351.
- **GitHub Actions run ID:** `46076805329`.
- **Workflow result:** completed / success.
- **Source branch:** `build/stage-select-menu`.
- **Exact branch head / source commit:** `b2914a9088466143ebacba0041ac0b2df23e4c7f`.
- **Workflow run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/46076805329
- Build #351's final commit fixes a remaining Stage Select smoke-test variable collision. Earlier commits on this same feature branch introduced the cinematic Stage Select screen and stage-aware save routing.
- The user tested the Build #351 APK and confirmed the Stage Select flow is working. Preserve it as the functional baseline for the next visual refinement.

Expected navigation:
1. **New Game** → opening intro cinematic → Stage Select.
2. Choose **Woodlawn Suburbs** → existing Mission Select map for Stage One.
3. **Continue Game** → choose a save slot → directly open that save's corresponding stage Mission Select map. Continue must bypass Stage Select.
4. Keep stage selection extensible so future unlocked stages can be listed vertically. Continue/save routing must select the correct stage for each save.

### Requested Stage Select visual redesign — approved direction, not yet implemented

The current Stage Select implementation uses an atmospheric background and a full-width bottom menu panel. The user does not want the panel treatment and has approved a minimalist, unboxed text overlay based on the previously generated visual mockup.

Required appearance:
- Large, bold uppercase **“STAGE SELECT”** heading in the upper-right.
- Match the approved mockup's distressed/block-like white lettering, scale, spacing and proportions as closely as possible; add the same crimson-red accent/illumination behind the heading.
- Directly underneath, show **“STAGE 1 – WOODLAWN SUBURBS”** in bold white lettering, matching the reference.
- Selected stage text gets a soft, diffused white glow/pulse, similar in feel to the pulsing red X on the Mission Select screen.
- Future unlocked stages appear as a vertical list beneath Stage One, using the same typography, spacing and selected-state treatment.
- **No** panel, box, border, full-width bottom strip, “click here” prompt, instruction text or extra button copy.
- Preserve the approved text treatment as a separate transparent UI overlay above the background. Keep background artwork and UI overlay independent so the background can be replaced later without rebuilding the typography.
- Do not substitute a generic font or redesign the composition. Use the approved mockup as the visual reference and recreate its letterforms/lighting as closely as the available asset workflow permits.

### Background image handoff — pending user confirmation and visual inspection

- The user said they are uploading a replacement Stage Select background into the repository's `images/` directory.
- The latest `main` upload commit at the time of this handoff is `e3053b2467beaea1f9aaff7b5a3730d8f5d75901` (2026-11-27 23:11:15 UTC). It adds `images/Gemini_Generated_Image_cqsqaqcqsqaqcqsq.jpeg` (925,078 bytes; blob `3ba205f7ea4d20b8e1e90020dc59baad26ba889d`). Treat this as a newly uploaded candidate only; the user has not yet explicitly confirmed that this is the intended replacement background.
- The previous repository image `images/stage select screen.jpeg` remains present on `main`. Do not assume it should remain the active background once the user confirms the new upload.
- The assistant has not yet visually inspected the newly uploaded candidate in this handoff. Do not claim to have seen it or judge its composition until the actual image bytes are retrieved and inspected.
- Wait for the user's explicit confirmation that the upload is complete / identify the intended file. Then inspect the actual image, verify its dimensions and aspect ratio, and plan the Stage Select background replacement while preserving the transparent text overlay as an independent layer.
- Do not change game code, artwork, or the Stage Select layout until the image has been inspected and the user has approved the implementation approach.

### Live repository status at this handoff

- `main` head: `e3053b2467beaea1f9aaff7b5a3730d8f5d75901` — upload-only commit adding the image candidate above.
- Latest `main` workflow: Build #352, run ID `46081059272`, completed / success. This run is for the upload commit; it does not mean the Stage Select feature branch was merged into `main`.
- Stage Select feature branch head: `build/stage-select-menu` at `b2914a9088466143ebacba0041ac0b2df23e4c7f`; Build #351 passed on that exact commit.
- Keep these refs distinct. For Stage Select implementation work, start from the verified `build/stage-select-menu` feature branch and preserve its working New Game / Continue routing. Do not silently switch to `main` and lose the feature branch changes.
- Before any code changes, re-check the current branch head and latest workflow result. Keep changes limited to the Stage Select background and separately layered typography/glow requested above; do not touch the opening/victory cinematics, dialogue panels, boss sequences, gameplay, saves, maps or other systems.

## 21. Authoritative development baseline — Build #354 (2026-11-27)

**This section supersedes earlier "current checkpoint" instructions in sections 9, 10, 19 and 20 wherever they conflict. The user explicitly selected Build #354 as the version from which all future changes must proceed.**

### Selected baseline APK and source

- **Android build:** #354.
- **GitHub Actions run ID:** `46082310895`.
- **Workflow result:** completed / success; the `Export Android APK` job completed successfully.
- **Exact source commit:** `4b46e2b9d8c045b1a65e03ca586a8e3792f489f3`.
- **Source branch used for this fresh rebuild:** `build/rebuild-4b46e2b`.
- **Original feature branch containing the source commit:** `feature/mission-select-map-replacement`.
- **Workflow run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/46082310895
- The rebuild made no game-code or asset changes; it produced a fresh APK from the exact selected source commit.
- **APK asset:** `TheLegendOfJohnnyRedeye.apk`.
- **APK size:** 149,986,826 bytes.
- **APK SHA-256:** `6fba6d59fcdacc0fd42525b35be83adf43f643ae4d9fadc78a8aae867094506f`.
- **Rolling release URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- The APK was verified against Build #354's successful run and release metadata at the time it was provided. Because `android-latest` is a rolling release, re-check the release commit and asset before reusing this URL.
- The user explicitly confirmed that Build #354 is the version to use as the development starting point going forward. Do not default to Build #326, #351, or another older checkpoint.

### Features that must be present in this baseline

1. **Updated Mission Select screen artwork:** source commit `4b46e2b` updates the Mission Select art smoke-test expectation to `res://images/Gemini_Generated_Image_kglbemkglbemkglb.jpeg`, replacing the previous `3urpcr3urpcr3urp` image expectation. The mission-select replacement implementation and its art are part of this source history.
2. **Updated Matt-ijuana victory screen:** the selected source history includes the updated victory artwork and the restored Matt-ijuana victory presentation. Preserve the artwork, dialogue popup, nighttime atmosphere, audio and victory-to-phone-cinematic sequence already in this baseline.
3. Preserve all existing Stage One gameplay, maps, boss phases/animations, music, sound effects, pickup behaviour, save progression and cinematic sequences.

### Stage Select work going forward — correct branching strategy

- The user wants to add the Stage Select screen **on top of Build #354**, not switch to the older Stage Select implementation branch as the new baseline.
- Build #351 on `build/stage-select-menu` (`b2914a9088466143ebacba0041ac0b2df23e4c7f`) is historical reference material for the previously implemented Stage Select navigation and visual direction only. It is not the source baseline for new work because it predates the selected Build #354 Mission Select/victory-screen source.
- Before implementing Stage Select, inspect and compare the Build #351 Stage Select changes against the Build #354 source. Port/re-implement only the required Stage Select functionality onto a new working branch created from exact commit `4b46e2b9d8c045b1a65e03ca586a8e3792f489f3`. Do not merge or reset Build #354 onto the older #351 branch in a way that drops the updated Mission Select or Matt-ijuana victory work.
- Preserve the previously user-approved Stage Select navigation intent: New Game → opening intro → Stage Select → choose Woodlawn Suburbs → existing Stage One Mission Select map; Continue Game → select save → open that save's corresponding Mission Select map directly, bypassing Stage Select.
- Preserve the approved minimalist, unboxed Stage Select visual direction recorded in section 20, subject to checking it against the selected baseline and the user's latest instructions.
- Any future Stage Select APK must be built from a descendant of Build #354's exact source commit, and its workflow run must be green before an APK is provided. Confirm the resulting APK still contains both updated screens.

### Resume instruction

Read this master file first. **Start all future implementation from Build #354 source commit `4b46e2b9d8c045b1a65e03ca586a8e3792f489f3` (or a verified descendant), not from Build #326 or the older Build #351 Stage Select branch.** Build #354 is the user's selected authoritative base for adding Stage Select while retaining the updated Mission Select and Matt-ijuana victory screens.


## 21. User-confirmed working baseline — Stage 1 map APK (2026-11-28)

- **User-tested GitHub Actions build:** **Build #392** (Android workflow run #392, run ID `46115006113`). This is the build number the user sees on GitHub and the APK they installed and confirmed working.
- **Authoritative source revision for Build #392:** commit `e5de8a40b3475fa037bef34ad728e6d6f80b085b`.
- **Source branch name:** `build/375-stage1-map-image`. The number `375` is part of the branch name only; it is **not** the tested build number and must not be referred to as the working APK's build number.
- **Verification:** GitHub Actions run #392 completed with conclusion `success` for that exact commit. The user independently confirmed that the APK they tested works.
- **Mission Select artwork:** use the exact supplied file `images/stage 1 map.jpeg`; `scripts/main.gd` references it as `res://images/stage 1 map.jpeg`. Preserve the image unchanged.
- Treat Build #392 and its exact tested source revision—not the older Build #354 note above and not the failed workflow run #391—as the current user-approved development starting point. Build #391 (`46114542527`) failed and is not the baseline.
- Create all future feature branches from `e5de8a40b3475fa037bef34ad728e6d6f80b085b` (or a verified descendant). Do not silently substitute another branch, commit, or older build. Keep the tested branch and commit intact as the recovery checkpoint.
- The current `main` branch has diverged from this tested branch. Do not force-reset or overwrite `main` to promote the baseline; reconcile the histories deliberately before changing the default branch. This note records the exact source the user approved so future work starts from the working APK's code.


## 22. Stage Two map and “Death Drive” naming — Build #408 (2026-11-28)

**This section supersedes earlier current-checkpoint and next-task instructions wherever they conflict.** The latest verified development checkpoint is Build #408 on the Stage Two feature branch.

### Current verified Android build

- **Android build:** #408.
- **GitHub Actions run ID:** `46126463646`.
- **Workflow result:** completed / success.
- **Source branch:** `build/stage2-map`.
- **Exact source commit:** `408c50fd27fa257222ecef3027e1edbe9f344a99`.
- **Parent source commit:** `ead9791437a5945a7c781c9b661e2779439bb19c`.
- **Workflow run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/46126463646
- The final workflow run completed successfully for the exact branch head above. Do not confuse the branch's earlier build/source numbers with the actual tested build number #408.
- The user reviewed the latest result and said it looks great. Do not claim a separate fresh-install/device test unless the user explicitly reports one.

### Stage Two naming now implemented

- Stage Two's official display name is **Death Drive**.
- The Stage Select entry displays **STAGE 2 — DEATH DRIVE** when unlocked and **STAGE 2 — DEATH DRIVE — LOCKED** while locked.
- The Stage Two Mission Select header displays **STAGE TWO / DEATH DRIVE / MISSION SELECT**.
- The smoke tests were updated to assert both the locked/unlocked Stage Select labels and the Mission Select title.
- Main implementation commit: `ead9791437a5945a7c781c9b661e2779439bb19c`.
- Final test commit and Build #408 source: `408c50fd27fa257222ecef3027e1edbe9f344a99`.
- Preserve the exact name “Death Drive” and capitalization in both locations. Do not change Stage One naming or other screens as part of this feature.

### APK release verified for Build #408

- **Asset:** `TheLegendOfJohnnyRedeye.apk`.
- **Size:** 153,542,786 bytes.
- **SHA-256:** `e43d5f4d36ea7ef47afc861a4ff86640ffb30e222d2d8163516fc5bd234b8b5f`.
- **Release tag:** `android-latest`.
- **Asset updated:** 2026-11-28 08:40:57 UTC.
- **Direct APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- The release body identifies source commit `408c50fd27fa257222ecef3027e1edbe9f344a99`; the APK was exported, package-checked and signature-verified by the successful workflow.
- This is a rolling release URL. Always verify the asset timestamp and source commit before presenting it as a later build.

### Current development baseline and resume instructions

1. Start future Stage Two work from `build/stage2-map` at exact commit `408c50fd27fa257222ecef3027e1edbe9f344a99`, or a verified descendant—not from the older Build #392, #354, or #351 checkpoints.
2. Keep the tested Build #392 source branch and commit intact as a historical recovery checkpoint. Do not force-reset or rewrite `main` to promote a feature branch.
3. The Stage Two map implementation and its current navigation/progression are part of the Build #408 source branch. Inspect the live branch and relevant files before extending it; do not assume the feature branch has been merged into `main`.
4. Preserve all working Stage One content, map artwork, gameplay, bosses, cinematics, music, sound effects, save progression and Mission Select behaviour.
5. Keep Stage Two named **Death Drive** on both Stage Select and Mission Select. Build and verify an Android APK with a green Actions result before providing it.
6. The master handoff file is maintained on `main` separately from the feature branch. This documentation update does not merge or change game code on `build/stage2-map`.


## 23. Stage Two Mission One cinematic and briefing — implementation branch / CI pending (2026-11-28)

- The user requested that selecting the first X on Stage Two Mission Select play a full-screen cinematic image with its supplied audio, then transition smoothly to the Stage Two Mission One briefing when the audio finishes.
- The briefing objective must read exactly: **“Make your way down Woodlawn Road to meet with Al at Toke Cannabis.”**
- The user requested smooth transitions; preserve the existing fade-in/fade-out treatment and do not make abrupt cuts.
- Implementation branch: `build/stage2-mission1`, created as a descendant of the verified Build #408 source branch `build/stage2-map` at commit `408c50fd27fa257222ecef3027e1edbe9f344a99`.
- The branch contains the Stage Two Mission One marker, opening cinematic, audio-finished handoff, briefing artwork, heading and objective, plus gameplay smoke-test coverage. The supplied archive is `images/Stage 2.zip`; the workflow extracts it to `images/stage2_mission1_assets/`.
- **Defect found and corrected:** in `scripts/main.gd`, the existing Stage Two Mission Select return-button pulse had its second `tween_property(..., 1.0, 1.15)` call truncated to the incomplete line `stage_return_pulse.tween_property`. Restored the complete second tween call exactly as it appears in the Build #408 baseline.
- **Fix commit:** `d613f5f33758bae9ae65d0f156b3a920192b4183` — “Fix truncated Stage Two mission branch tween call”.
- The fix is committed on `build/stage2-mission1`. This is a descendant of Build #408 and preserves the Build #408 recovery checkpoint.
- **CI is not yet verified for the fix commit.** Do not claim an APK is ready or that the build is green until the GitHub Actions run for commit `d613f5f33758bae9ae65d0f156b3a920192b4183` completes successfully and the APK/release is verified. If it fails again, inspect the exact failing workflow step and logs, then make the smallest targeted correction.
- Resume by checking the latest Actions run for `build/stage2-mission1` / commit `d613f5f33758bae9ae65d0f156b3a920192b4183`. Do not ask the user to paste logs or re-explain the project. Preserve all Build #408 gameplay, art, audio, progression and Stage One behaviour.



## 24. Truck animation workstream — source assets uploaded; preparation only (2026-12-01)

**User's current instruction:** Work exclusively on the truck animations for now. The user is still preparing the panoramic street view; do not wait for it, generate a replacement for it, or modify any street/panorama assets as part of this workstream.

### Scope and visual source

- The user supplied an original reference image showing the red-and-cream vintage pickup with two characters: the long-haired, bearded driver wearing dark sunglasses, and the bald, bearded passenger wearing round glasses riding in the truck bed.
- Preserve the exact truck design, paint scheme, proportions, wheels, trim, and both characters' recognizable appearances and clothing. Do not substitute characters or invent a different vehicle.
- The user expects the truck sequence to suit the game's arcade style and look smooth and polished, not like disconnected still images.
- The user described the intended in-game roles as Gil driving and Johnny riding in the truck bed. Preserve those role assignments when implementing the sequence.
- The original street panorama is not available yet and is explicitly out of scope. Truck animation work must be designed so it can later be placed over the user's completed street panorama without needing to redraw or rebuild the animation frames.

### Uploaded source files (verified on main)

All files below are present in `images/truck_animation_source/` on `main`:

1. `Gemini_Generated_Image_tuufontuufontuuf.jpg` — original truck reference image (18,453 bytes; blob `2a89bdebf9f8977ee0f09de95d1f3e8b858eaf6a`).
2. `file_0000000006f8822f8195f320160546d4.png` — generated animation atlas source 1 (2,798,690 bytes; blob `533b9e0a4eb0509426d12b41a52c0af0aea3cc32`).
3. `file_0000000035e8822f9b917096be1ea2d2.png` — generated animation atlas source 2 (2,861,379 bytes; blob `fefc6b6103af57ba533d75b758c50704f6b855c8`).
4. `file_00000000a5b0822fa10af0c43f416371.png` — generated animation atlas source 3 (2,811,891 bytes; blob `5b590cd79dd9b92cd4543d141f81d9b851fd8edf`).
5. `README.md` — folder note.

The three generated atlases are source/reference artwork only at this stage. Do not assume they are correctly gridded, transparent, evenly scaled, or directly usable as runtime sprite sheets. Inspect the actual image bytes and dimensions before extracting or committing derived assets. Check cell boundaries, character/vehicle consistency, transparency, cropping, and whether each proposed frame is genuinely distinct and animation-continuous.

### Desired animation coverage

Prepare a complete, practical animation set, prioritizing the actions the game will actually use:

- Idle / engine vibration.
- Forward driving at slow, normal, and fast speeds; acceleration and deceleration.
- Reverse driving.
- Directional street movement (up/down lane movement and diagonal/turning transitions as appropriate to the game's camera and movement model).
- Wheel rotation, suspension travel, chassis bounce, and body lean.
- Braking, hard stop, tire skid, and recovery.
- Road bumps / potholes, suspension compression and rebound, small jumps and landings where appropriate.
- Front, rear, and side impact reactions; collision jolt, recoil, and settling.
- Dust, tire smoke, exhaust smoke, sparks, and debris as separate effects where practical.
- Headlights / brake lights / horn visual response if supported by the current game design.
- Driver and passenger movement/reactions that remain consistent with their reference designs.
- Damage/breakdown states only if they are appropriate to the planned gameplay; do not add destructive or explosive actions merely because an atlas depicts them.

Use separate, logically named sprite sheets or animation resources for the vehicle, characters, and effects where that produces cleaner frame timing and reuse. Keep cell dimensions, pivot/origin, baseline, frame order, and playback rates documented. Avoid baking street scenery into the truck sprites.

### Safe workflow and change boundaries

1. This update records the starting reference only. **No game code, scene, runtime asset, animation, panorama, or gameplay files have been changed by this handoff update.**
2. Before implementation, inspect the live repository state and identify the correct source branch/checkpoint. The existing master file records Build #408 as the verified Stage Two map checkpoint and separately records the Stage Two Mission One branch/fix commit `d613f5f33758bae9ae65d0f156b3a920192b4183` as awaiting CI verification. Do not silently assume that branch is green or that it has been merged. Verify live refs and Actions before creating a truck-work branch.
3. Create a dedicated truck-animation feature branch from the appropriate verified project source checkpoint. Keep the user's existing working game and recovery checkpoints untouched.
4. First inspect and document the source atlases; then extract/clean frames and create game-ready animation resources. Do not replace the supplied source images.
5. Keep the truck animation work isolated. Do not modify the street panorama, Stage Select, Mission Select, cinematics, bosses, player/enemy gameplay, music, sound effects, saves, collision systems, or unrelated UI.
6. Integrate only after the derived frames have been inspected for visual continuity and compatibility with the actual game scene/camera. Preserve existing gameplay and performance.
7. Run relevant tests and the Android build. Do not call the feature complete or provide a test APK until the relevant GitHub Actions run is green and the APK artifact/release is verified.
8. Update this master file again after meaningful milestones, including the feature branch, source commit, generated asset paths, test results, workflow run, and APK details.

### Current status / next action

- **Status:** source images uploaded and recorded; no truck animation implementation has started.
- **Next action:** inspect the three atlas files and original reference image at full resolution, measure their actual dimensions and alpha channels, assess frame/cell usability, and prepare an extraction plan. Do not ask the user to upload the street panorama for this task.


## 26. User-supplied phone APK — authoritative pre-driving baseline (2026-12-03)

**This section supersedes the earlier Build #475 current-checkpoint and resume instructions wherever they conflict.** The user uploaded the APK currently installed on their phone and explicitly identified it as the most up-to-date game version from before the Stage Two driving-sequence changes began. Treat that exact uploaded APK as the definitive functional baseline for all subsequent work.

### Best-supported GitHub build match

- **Matched GitHub Actions build:** **Build #483**.
- **Workflow run ID:** `46506433005`.
- **Run result:** completed / success.
- **Source branch:** `build/stage2-mission1`.
- **Exact source commit:** `898b2e4e0fef6fa5d51edb870bc03df11e078b4b`.
- **Commit message:** `Update gameplay smoke test for paused slingshot pickup`.
- **Run started:** 2026-11-30 20:28:08 UTC.
- **Run completed:** 2026-11-30 20:36:46 UTC.
- **Run URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/46506433005
- GitHub's live Actions record confirms the exact branch, head SHA, build number and successful conclusion above.
- The uploaded APK's embedded file timestamps were inspected in the conversation and showed **2026-11-30 20:36**, which closely matches Build #483's completion time. The APK's recorded SHA-256 fingerprint is `3fdc33c1f3662b82fe967634648d059695ad00987b9064ff57ff040526428eb6`.
- **Identification confidence:** Build #483 is the strongest supported match based on the APK's embedded timestamps and the successful Actions run. A byte-for-byte comparison against the original Build #483 artifact was not possible, so this is not cryptographic proof that the uploaded APK is identical to that run's exported APK. The user's uploaded file itself remains the authoritative baseline regardless.

### Required baseline content to preserve

Build #483's source inspection confirms these expected assets and Stage Two flow:

1. Stage Select uses `images/stage select screen.jpeg`.
2. Stage One Mission Select uses `images/stage 1 map.jpeg`.
3. Stage Two Mission Select uses `images/Stage 2 map.jpg`.
4. Stage Two first-X selection opens the Mission 1 briefing first.
5. Starting the mission launches the existing Gil and Johnny opening cinematic, including its existing dialogue/audio and pulsing headlights.
6. When the cinematic audio finishes, the game returns to the Stage Two Mission Select map because driving gameplay had not yet been implemented in this baseline.
7. Preserve all Stage One gameplay, artwork, maps, bosses, animations, pickups, audio, save behavior, and UI.

### Development rules from this checkpoint

- Use the uploaded phone APK as the functional reference, not Build #496 and not the rolling `android-latest` release without checking its source.
- Build #483 / commit `898b2e4e0fef6fa5d51edb870bc03df11e078b4b` is the best-supported GitHub source match and the correct starting point for the driving-sequence work.
- Build #496 was produced from `main` at a different commit and is not the correct foundation. Do not port its whole project state or overwrite this baseline with it.
- Implement new driving-sequence work on a separate feature branch descended from the verified Build #483 source. Port only the requested driving work and assets; do not regress existing screens or behavior.
- Before delivering another APK, verify the build's exact source branch and SHA, confirm a green Actions result, verify the APK artifact/release, and regression-check the established Stage One and Stage Two flows.
- The user has not asked to replace this baseline. Keep the original APK fingerprint and Build #483 reference intact as the recovery checkpoint.


## 27. Rollback to Build #790 checkpoint (2026-12-11)

- User requested restoration to the APK from Android workflow Build #790.
- Build #790 completed successfully: run ID `48798185269`, source branch `main`, source commit `2dd5db32457e1b1ec7caabf892f381d5069800a7`.
- The `development/stage2-driving` branch was restored to that exact Build #790 source commit. The former Build #825 head `7bbd7ba2dfb6d18200382879355efc3437aa85b0` is preserved as branch `backup/pre-build-790-rollback-20261211`.
- The Android workflow only auto-runs on `main`, `build/*`, and `feature/cinematic-new-game-intro`; therefore the rollback branch update alone does not create a new APK. This master-file checkpoint commit on `main` triggers a fresh Android export from the Build #790 game source without changing game code.
- Do not resume Davy Jones repair or other post-790 work unless the user explicitly requests it.
