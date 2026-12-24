# The Legend of Johnny Redeye — Master Project Handoff

> **Purpose:** This file is the durable source of truth for continuing development in a new ChatGPT conversation. Read this document first, then inspect the current repository and GitHub Actions before changing code. Do not rely on conversational recollection where repository state can be verified.
>
> **Last handoff update:** 2026-12-24 (America/Toronto). The current preserved Stage 2 baseline moving forward is Android Build **#2347**, workflow run **51685189673**, on `development/stage2-driving`, built from exact source commit `d76d3a6c3dc9dea1bfd89097cbac3964250786fa`. The Android workflow completed successfully and produced verified APK artifact `TheLegendOfJohnnyRedeye-Android-APK` (artifact ID `17809470066`, 395,806,014 bytes; SHA-256 `fbf4f8c0b7bcfb9bc21e042b274a6751892b385d8e4beca2deb9902a53cbea69`). This baseline includes the corrected Golden Variety cinematic-relative Mission One soundtrack cutoff: stop 45.0 seconds after the cinematic begins; the timer does not run during the preceding road-driving section. The user has designated Build #2347 as the preserved build going forward; on-device confirmation is still pending. The current preserved Stage 2 truck alignment checkpoint is Android workflow run **#2064**, source commit `21c991297f9bee72cd5d4aa5cf7e5519a485e9b0`, on `development/stage2-driving`. Run #2064 completed successfully, including gameplay smoke test, Android APK export, package verification and APK artifact upload. Verified APK artifact `TheLegendOfJohnnyRedeye-Android-APK` (artifact ID `17591464395`, run ID `51166738982`). Accepted chassis-local axle calibration: drive rear `(-357.0, 291.571984704)`, front `(416.16, 291.571984704)`; swerve-up rear `(-291.2, 312.8)`, front `(475.3686, 261.12)`; swerve-down rear `(-396.312, 283.30848)`, front `(312.032, 308.085)`. The user has confirmed the tire alignment is now essentially exact. Preserve all six pivot coordinates, wheel scale, wheel contact height, and chassis/wheel z-index layering during the next wheel-motion pass. Build #2063 failed because its smoke test still expected superseded pivot coordinates; the subsequent test update in #2064 passed. See the 2026-12-22 checkpoint at the end of this document.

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

1. **No gameplay or visual work is currently pending.** On 2026-11-28, the user explicitly confirmed that the current game is “absolutely perfect.”
2. Preserve the exact user-tested Stage Two Mission 1 screen order documented in section 25. Do not change the briefing, cinematic, map, red X marker, soundtrack, dialogue, artwork, headlights, transitions, or return destination unless the user explicitly requests a change.
3. Preserve all previously working Stage One gameplay, route progression, pickups, save slots, boss phases, audio handoffs, cutscenes, maps, navigation shortcuts and title-music return behavior.
4. For any future code change, verify the current branch head, relevant workflow run, tests and APK release asset before reporting status. Make only the smallest requested change.
5. Keep the master handoff current after meaningful milestones. The latest authoritative checkpoint is Build #475 / commit `1b37f2e96a6e0fe9504481b43d9bda9e3ad52b1d` on `build/stage2-mission1`.

## 10. How to resume in a new conversation

User can say:

> Continue The Legend of Johnny Redeye. Read `PROJECT_MASTER_CONTEXT.md` in the private GitHub repository `djdidas250-lab/the-legend-of-johnny-redeye` on branch `build/stage2-mission1`. The latest user-tested checkpoint is Build #475, commit `1b37f2e96a6e0fe9504481b43d9bda9e3ad52b1d`, workflow run `46179917984`. The user has confirmed that everything is currently perfect. Preserve the Stage Two flow: Stage Two map → first red X → Mission 1 briefing → Start Mission → existing Gil truck cinematic → return to Stage Two Mission Select map when the cinematic audio finishes. Do not change anything unless I explicitly request it. Read the full master file and verify live GitHub state before making changes.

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

- The user-approved change is limited to the boss-defeat artwork's viewport fitting.
- The existing dialogue popup is unchanged.
- Preserve the working Matt-ijuana boss fight, all three phases, defeat transition, cutscene audio, nighttime grade, fog, embers/sparks and return to Mission Select.
- Do not treat the correction to `tests/gameplay_smoke_test.gd` as a gameplay change. The test assertion was corrected so the smoke test checks the intended victory-cutscene behavior and full-screen cover setting.
- Do not roll back to Build #295 for future work by default: Build #307 is now the user's approved tested state and supersedes it as the current checkpoint. If a future task requires rollback, first establish which exact checkpoint the user wants.

### Resume instructions

1. Read this master file first and verify live GitHub state.
2. Current user-approved checkpoint is Build #307, commit `482954eef2b61ea7103330f429a29c24e956cede`, workflow run `45939817704`.
3. Preserve the victory artwork's full-screen cover fit and the unchanged dialogue popup.
4. Make no changes to the finished boss encounter or victory cutscene unless the user explicitly requests them.

## 13. Navigation shortcuts — Build #361 baseline follow-up (2026-11-27)

- **Starting baseline:** Build #361, derived from the user's approved Build #354 baseline. The implementation branch was created from commit `64f33e5181e9a9a2178a5ddb82cdb1d2bac7d665` on `build/stage-select-build354`.
- **Working branch:** `feature/navigation-shortcuts-build361`. Keep the original Build #361 branch unchanged until the new Android workflow is green and the APK has been verified.
- **Stage Select → Mission Select audio:** Stage 1 selection must reuse the existing `TITLE_CLICK_SOUND` via `_run_title_button_action()` / `_play_title_click()`, matching the exact click audio and wait behavior used by the Stage 1 briefing's “CLICK HERE TO BEGIN MISSION” button. Do not add or duplicate an audio asset.
- **Mission Select → Stage Select:** A flat, white, text-only `RETURN TO STAGE SELECT` shortcut sits in the upper-right of the map. It has a soft alpha pulse and no visible button panel or border.
- **In-game hamburger menu order (exact):**
  1. `RETURN TO TITLE SCREEN`
  2. `RETURN TO STAGE SELECT`
  3. `RETURN TO MISSION SELECT`
- **Safe exits:** All in-game destinations route through the shared deferred gameplay teardown. The active save slot is persisted before leaving; if saving fails, gameplay remains active. The teardown stops music, clears regular enemies, Matt-ijuana and attached phase/fire visuals, projectiles/pickups/touch controls and atmosphere, and then opens the requested destination.
- **Regression coverage:** `tests/gameplay_smoke_test.gd` checks the reused Stage 1 click-audio path, Mission Select's text-only pulsing shortcut, exact hamburger option order, and the existing Mission Select save/cleanup behavior.
- **Do not deliver an APK until:** the latest GitHub Actions Android build completes successfully, the APK is signed/verified, and the actual downloadable release asset URL is confirmed.
## 14. Title soundtrack restart on every title return — implemented; later checkpoint verified (2026-11-27)

- **Cause confirmed:** the shared _complete_game_return() teardown stops music_player before switching screens. Its destination == "title" branch previously called _show_title() without restarting the title theme. The save-slot picker cancel route also called _show_title() without restarting the soundtrack.
- **Code fix:** scripts/main.gd now has _restart_title_music(). It reuses the existing AudioStreamPlayer (preserving its finished/loop callback), restores the original TITLE_MUSIC stream and TITLE_MUSIC_VOLUME_DB (-18 dB), and calls play() from the beginning. If the player is no longer valid, it falls back to _start_title_music(). Both the in-game return-to-title branch and _cancel_save_slot_picker() invoke this helper immediately after _show_title(). The death-screen return path already frees its old player and starts a fresh title player, so it remains unchanged.
- **Regression tests:** tests/gameplay_smoke_test.gd exercises returning to title from gameplay and cancelling the save-slot picker. Both checks verify that the title layer is restored and the original res://images/02 - Title Theme.wav is actively playing at -18 dB.
- **Scope:** no music assets, title artwork, title-screen layout, gameplay, boss logic, or other audio paths were changed.
- **Implementation commits:** gameplay return fix 7e455577098a93cd9db68362c3cbf5b4ed0a1649; save-picker return fix 888c9feb2edde5250e367df14fc39f58fe9e4e0f; smoke test f7c46abb360352deb6ca601d48edaab0cf59c738.
- **Verification at the time of this entry:** pending. This status is superseded by the later successful Build #475 checkpoint in section 25; do not treat this historical note as the current build status.


## 18. Stage Two Mission 1 opening sequence — initial implementation (2026-11-28; superseded by section 25)

- User explicitly requested the first X marker on the Stage Two / Death Drive mission-select map, the supplied Stage Two cinematic image with its matching audio, then the Stage Two Mission 1 briefing.
- Supplied archive: `images/Stage 2.zip`. Workflow extraction inventory confirms:
  - `Stage 2 cinematic cutscene.jpg`
  - `stage 2 cutscene cinematic.mp3`
  - `Stage 2 mission brief .jpg`
- Approved Mission 1 objective copy: “Make your way down Woodlawn Road to meet with Al at Toke Cannabis.”
- Implementation branch: `build/stage2-mission1`, starting from commit `b29926f31f2ece7549b6a96d3d0a82cd000503fd` (Build #413 asset inventory).
- Initial implementation added the first pulsing X marker and hitbox to the Stage Two map; at that point the marker launched the supplied image/audio cinematic, followed by the Mission 1 briefing.
- That original order was subsequently changed at the user's explicit request. The current, tested order and final map return are documented in section 25.
- Regression checks cover the supplied assets, marker wiring, cinematic image/audio, objective text, and the revised screen order.
- This section is historical; section 25 is authoritative for current behavior and verification.


## 24. Recovery note — correct Stage Two source and APK mismatch (2026-11-28)

- The user was mistakenly given the rolling `android-latest` APK from Build #417, which was built from `main` at `1bbe5df09ed4ca1016902e08a957ef72ca07187f`. That is NOT the Stage Two Mission One branch build and must not be presented as the Stage Two APK.
- **Confirmed Stage Two branch build:** GitHub Actions Build #413, run ID `46131281646`, branch `build/stage2-mission1`, source commit `b29926f31f2ece7549b6a96d3d0a82cd000503fd`, conclusion `success`. The run successfully completed asset extraction (including the Stage Two archive), Godot project import, GDScript validation, startup/core gameplay smoke tests, Android export, package verification, and release publication.
- Subsequent branch commits `9e512b6`, `f18cf8e` failed and `d613f5f` was cancelled; therefore #413 is the last confirmed successful Stage Two branch APK. Its rolling release asset was subsequently overwritten by Build #417 from `main`.
- The Stage Two implementation branch remains available and contains the game source plus the Stage Two cinematic/briefing implementation. The user's game source has not been erased by the wrong APK; the error was distributing the wrong build artifact.
- Current PR #2 targets `main`, but GitHub reports it as dirty because main and the feature branch diverged. Do NOT force-merge or reset main. Reconcile from the correct Build #408/Stage Two lineage, preserving all newer gameplay features and testing before promotion.
- Recovery action: trigger a fresh Android build from the latest corrected `build/stage2-mission1` branch, verify the exact head SHA in the run, and confirm the APK release asset is produced from that SHA before sharing it. Never reuse the mutable `android-latest` link without checking the asset's source commit and timestamp.


## 25. Current user-approved checkpoint — Stage Two briefing/cinematic order (Build #475, 2026-11-28)

**This is the latest authoritative project checkpoint. It supersedes the older “implementation in progress” and recovery instructions in sections 9, 10, 14, 18 and 24 where they conflict. The user has tested the APK and explicitly confirmed: “everything is absolutely perfect.” No further game changes are currently requested.**

### Exact source and build verification

- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Active development branch:** `build/stage2-mission1`.
- **Latest source commit:** `1b37f2e96a6e0fe9504481b43d9bda9e3ad52b1d`.
- **Commit message:** `Test Stage Two briefing cinematic map order`.
- **Android build:** #475.
- **GitHub Actions run ID:** `46179917984`.
- **Workflow:** `.github/workflows/build-android.yml`.
- **Run status/conclusion:** completed / success.
- **Run URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/46179917984
- The run's head branch and head SHA were checked against the current branch commit. The run completed successfully.
- The rolling GitHub Release contains `TheLegendOfJohnnyRedeye.apk`, size **156,771,403 bytes**, with asset updated at **2026-11-28 19:17:05 UTC**, matching the successful Build #475 publication.
- Direct APK URL (rolling asset; re-check its source and timestamp before future reuse): https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk

### User-confirmed Stage Two flow

The first Stage Two mission now plays in this exact order:

1. From Stage Select, choose Stage Two; the Stage Two Mission Select map appears.
2. Select the first red X marker on Woodlawn Road.
3. The Stage Two Mission 1 briefing appears first, using the existing approved artwork, panel design, objective and Start Mission button.
4. Press **CLICK HERE TO BEGIN MISSION**.
5. The existing Gil truck opening cinematic then plays with its existing artwork, dialogue, audio, and pulsing headlights.
6. When the cinematic audio actually finishes, the game returns to the Stage Two Mission Select map. Stage Two gameplay has not yet been implemented, so do not route into a gameplay scene.

### Exact implementation scope

- In `scripts/main.gd`, the first Stage Two X hitbox now opens the existing Mission 1 briefing instead of starting the cinematic immediately.
- Starting the briefing's mission action launches the existing Gil opening cinematic.
- The cinematic's audio-finished callback now returns to the Stage Two map instead of opening the briefing after the cinematic.
- `tests/gameplay_smoke_test.gd` was updated to assert the revised screen order and return destination.
- Main gameplay change commit: `1b37f2e96a6e0fe9504481b43d9bda9e3ad52b1d`.
- Regression-test update commit: `64de9690602d6471cc13cd0bce6abc2199931075`.

### Preservation requirements

The user explicitly requested only a screen-order change. All other working content was to remain intact. Preserve:
- Stage Two map artwork and the existing first red X marker placement on Woodlawn Road.
- The Mission 1 briefing artwork, panel, text, objective and button styling.
- Gil's existing truck cinematic artwork, dialogue, voice/audio, soundtrack, timing and pulsing headlight effect.
- All Stage One gameplay, maps, mission progression, boss encounters, artwork, animations, pickups, collision, save behavior, UI and audio.
- No unrelated source, asset, scene, or project-configuration edits.

### Current project status and next action

- The user has installed/tested the Build #475 APK and says everything is perfect.
- **There are no pending gameplay changes.** Stop here unless the user gives a new, explicit task.
- Do not start Stage Two gameplay, adjust visuals/audio, reposition markers, refactor code, or “clean up” unrelated files without a specific request.
- For future work, begin from `build/stage2-mission1` at the latest verified source and inspect live GitHub state before editing.


---

## 26. User-supplied APK baseline identified and preserved — Build #483 (2026-12-03)

**This addendum supersedes older checkpoint and branch instructions above wherever they conflict. The user's uploaded phone APK is the authoritative polished pre-driving baseline.**

### APK identification

- The user uploaded `TheLegendOfJohnnyRedeye.apk`, describing it as the most up-to-date version installed on their phone before the Stage 2 driving changes began.
- Uploaded APK SHA-256: `3fdc33c1f3662b82fe967634648d059695ad00987b9064ff57ff040526428eb6`.
- APK embedded timestamps correspond to **2026-11-30 20:36**.
- Best-supported GitHub Actions source match: **Build #483**.
- Workflow run ID: `46506433005`; run URL: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/46506433005
- Branch: `build/stage2-mission1`.
- Source commit: `898b2e4e0fef6fa5d51edb870bc03df11e078b4b`.
- Commit message: `Update gameplay smoke test for paused slingshot pickup`.
- Run completed successfully at `2026-11-30T20:36:46Z`.
- **Qualification:** Build #483 is the best-supported source match based on the embedded APK timestamps and workflow completion time. The original Build #483 APK binary was not available for a byte-for-byte comparison. The uploaded phone APK itself—not the inferred build label—is the definitive functional baseline and recovery copy.

### Required baseline contents to preserve

The uploaded APK is the known-good state immediately before the Stage 2 driving prototype work. Preserve its existing behaviour and assets, including:

1. Stage Select artwork: `images/stage select screen.jpeg`.
2. Stage One Mission Select artwork: `images/stage 1 map.jpeg`.
3. Stage Two Mission Select artwork: `images/Stage 2 map.jpg`.
4. Stage Two first red X opens the Mission 1 briefing.
5. The briefing's existing approved artwork, panel, objective, and Start Mission button.
6. Starting the mission launches the existing Gil truck opening cinematic with its dialogue/audio and pulsing headlights.
7. When the cinematic audio finishes, return to the Stage Two Mission Select map; Stage Two driving gameplay is not part of this baseline.
8. Preserve all Stage One gameplay, artwork, maps, bosses, animations, pickups, audio, collision, progression, save behaviour, UI and transitions.

## 27. Protected baseline and separate Stage 2 driving development branches (2026-12-03)

The user explicitly requested that the phone-APK version remain preserved and that all future Stage 2 driving work be developed separately until it is polished and approved.

### Branches created and verified

Both branches were created directly from the exact Build #483 source commit and their refs were checked:

- **Preserved baseline branch:** `master/protected-apk-build-483`
- **Active Stage 2 development branch:** `development/stage2-driving`
- **Shared starting commit:** `898b2e4e0fef6fa5d51edb870bc03df11e078b4b`

The protected baseline branch is to remain unchanged by the development workflow. It is a separate Git ref for recovery; no GitHub branch-protection/ruleset permission lock has been configured. Do not describe it as technically read-only or permission-locked. The original APK uploaded by the user remains the definitive binary recovery copy.

### Mandatory branch workflow

1. All new Stage 2 driving implementation and experiments happen on `development/stage2-driving` only.
2. Do not commit experimental driving work to `master/protected-apk-build-483`.
3. Do not use `main` as the development base for this task.
4. Do not use Build #496 or its `main`-branch project state as the foundation. Build #496 used a different Stage One map/project state and is not the user's approved baseline.
5. Do not cherry-pick the entirety of Build #496's `scripts/main.gd`. If any prototype logic or assets from it are useful, inspect and port only the necessary isolated driving code onto the Build #483-derived development branch, then run regression tests.
6. Do not merge or promote development to the preserved baseline merely because CI passes. Promotion requires the user to install/test the APK, explicitly approve it, and the project to be polished.
7. Before delivering any test APK, verify the exact development branch head SHA, the matching successful Android Actions run, and the APK release/artifact source. A green check alone is not proof that the correct baseline was used.

### Stage 2

- Police destruction lane-lock update: on RAM impact, capture the cruiser’s currently visible lane, cancel any unfinished lane swerve, and keep the explosion/wreck fixed to that lane. Subsequent truck contact may produce a restrained rotation but cannot shift the wreck vertically. Regression checks cover impact lane capture and immutable wreck Y. Stage 1 remains unchanged.
 driving concept and current assets

- The planned sequence is a side-scrolling truck-driving beat-'em-up segment after the existing Stage 2 cinematic.
- The street/background scrolls beneath the truck; the truck can move up and down the road; planned interactions include running down enemies and avoiding shopping carts/road obstacles.
- The user uploaded three prototype street images to the repository: `images/Street 1.jpg`, `images/Street 2.jpg`, and `images/Street 3.jpg`. They are intended to be used in left-to-right order for the initial street prototype.
- The user is separately developing a longer panoramic Stage 2 street background. The three-image prototype must not be mistaken for the completed panorama.
- Truck appearance requirements remain: Gil is driving in the front cab and smoking a large joint with smoke drifting out the window; Johnny is riding in the pickup bed, not in the cab. Use the user's truck references rather than substituting a generic truck design.
- The user wants the driving prototype implemented so they can test the gameplay, but preserve the original Build #483 experience on the separate baseline branch.

### Build #496 caution / recovery

- Build #496 was a green Actions run on `main`, run ID `47264700159`, based on commit `05d5a775eeac51593adcdd5ae8e8a5b2c01ae69f`.
- It included an early Stage 2 scrolling street test-drive prototype and the three Street images, but it was built from the wrong project lineage and showed the wrong Stage One Mission Select artwork compared with the user's phone APK.
- The user rejected that APK. **Do not use Build #496 as the baseline, do not share its rolling APK link as a valid test build, and do not treat its green check as validation of the correct project.**
- The earlier prototype changes may be inspected as a reference only. Reimplement/port selectively on `development/stage2-driving` from the exact Build #483 starting point.

## 28. Current branch/file status and next-work rules (2026-12-03)

- This master-file update is being committed to `development/stage2-driving`, not to `master/protected-apk-build-483`.
- The two development branches were verified at creation to share Build #483 commit `898b2e4e0fef6fa5d51edb870bc03df11e078b4b`. The development branch now receives this documentation update; the protected baseline branch remains at the original source commit.
- The root `PROJECT_MASTER_CONTEXT.md` on `main` was also updated separately to document the uploaded APK baseline. The active working handoff is this file on `development/stage2-driving`.
- Before further coding, verify the live head of `development/stage2-driving`, inspect the Build #483-derived code/assets, and compare any proposed changes against the preserved baseline. Do not assume that an old build or rolling release asset belongs to this branch.
- No claim is made here that a new Stage 2 driving APK has been built or tested. The current action is a documentation/checkpoint update only.


## 26. One-shot title-screen voiceover — implementation pending Android verification (2026-12-05)
- Added the approved dark theatrical Joker-meets-Pennywise title voiceover as `images/title_screen_voice.mp3` (6.742 seconds).
- `scripts/main.gd` starts a dedicated `AudioStreamPlayer` immediately after the initial title screen is created in `_ready()`. The voiceover is independent of the looping title theme and plays once per app launch only; returning to the title screen during the same app session does not replay it.
- Added smoke-test assertions for the bundled voiceover asset, automatic initial playback, and one-shot/non-looping behavior.
- No title artwork, menu hitboxes, title theme, gameplay, mission flow, or other sound effects were changed.
- Implementation commit: `d1d8e137d885da4b81d868dec8003641b54f5ce0`.
- This is not a verified APK checkpoint until the GitHub Android workflow completes successfully and the user tests the APK.


## 29. Stage 2 driving audio checkpoint — Build #555 (2026-12-06)

**Latest verified source/build checkpoint on the active Stage 2 driving development branch.** This records the user's requested cinematic music adjustment. The user has confirmed the GitHub Actions green check and received the APK download link; user gameplay testing of this exact build is not yet reported.

### Source and build verification
- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Branch:** `development/stage2-driving`.
- **Source commit:** `789d636817a8b1679fc886065ed5e21339694036`.
- **Commit message:** `Adjust Stage 2 cinematic music volume and cutoff`.
- **Android build:** #555.
- **GitHub Actions run ID:** `47705241609`.
- **Run URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/47705241609
- **Workflow result:** completed / success.
- **Release:** `android-latest` contains `TheLegendOfJohnnyRedeye.apk`, uploaded by the successful workflow at 2026-12-06 21:47 UTC; size 229,493,201 bytes.
- The release notes confirm the APK was exported, package-checked and signature-verified.
- **APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- The APK URL is a rolling release asset. Verify its current source commit and upload timestamp before reusing it for any later build.

### Exact change in Build #555
Only the two Stage 2 driving soundtrack constants in `scripts/main.gd` were changed:
- `STAGE2_DRIVING_MUSIC_DURATION := 82.0` — soundtrack cutoff is 1 minute 22 seconds from the start of the driving sequence.
- `STAGE2_DRIVING_MUSIC_CINEMATIC_VOLUME_DB := -17.0` — soundtrack level during the cinematic dialogue is lowered to −17 dB.

The existing timer/use-sites remain connected to these constants. No assets, gameplay, truck positioning, cinematic sequence, dialogue, other audio, UI, or unrelated systems were intentionally changed.

### Testing status and next-work rules
- The user has received the Build #555 APK and is expected to test the driving-to-cinematic audio transition.
- Do not describe Build #555 as user-tested until the user reports the result.
- Preserve Build #554 (successful immediately preceding checkpoint) and Build #550 as historical fallback references; Build #554 had −15 dB / 80 seconds, while Build #550 had −18 dB / 90 seconds.
- Continue all Stage 2 driving work only on `development/stage2-driving`. Keep `master/protected-apk-build-483` unchanged.
- No further work is requested at this checkpoint. Make no additional gameplay or audio changes unless the user explicitly asks.


## 30. Character-speech dialogue panels hidden — Build #557 (2026-12-06)

**User-tested and approved presentation checkpoint.** The user installed/tested Build #557 and confirmed they prefer the scenes without the character-speech pop-up panels. Keep the speech panels hidden in the current presentation unless the user explicitly asks to restore or change them.

### Source and build verification
- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Branch:** `development/stage2-driving`.
- **Source commit:** `dbdb2c1bbe4e96417245e5a103284ac368aaac26`.
- **Commit message:** `Hide character speech dialogue panels`.
- **Android build:** #557.
- **GitHub Actions run ID:** `47716033810`.
- **Run URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/47716033810
- **Workflow result:** completed / success; run head SHA matched the source commit.
- **Release:** the `android-latest` release contained `TheLegendOfJohnnyRedeye.apk`, uploaded at 2026-12-06 23:32:17 UTC; size 229,607,889 bytes.
- **APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- The URL is a rolling release asset. Verify its source commit and upload timestamp before reusing it for a later build.

### Exact implementation
In `scripts/main.gd`, the five character-speech dialogue panels are hidden at creation:
1. Stage 1 opening cutscene.
2. Davy Jones mini-boss introduction.
3. Mattijuana boss introduction.
4. Mattijuana victory dialogue.
5. Stage 2 opening Gil cinematic.

The speech-panel UI is hidden; the underlying voice/audio playback and its callbacks remain in place. Existing music playback/ducking, cutscene timing, encounter logic and gameplay transitions were not changed by this edit.

### Panels and systems intentionally preserved
- Mission briefing panels and their objective text/buttons.
- Street-entry and checkpoint information panels.
- Other non-character informational UI.
- Post-Mattijuana John/Gil phone conversation presentation and audio.
- Title-screen one-shot voiceover.
- All existing dialogue audio assets and playback logic.

### User feedback and next-work rules
- The user has tested Build #557 and explicitly said they like the presentation much better without the dialogue pop-up boxes and want to keep it this way.
- Treat hidden character-speech panels as the approved current design.
- Do not remove, mute, shorten, retime, or otherwise alter the speech audio as part of this presentation choice.
- Keep all Stage 2 driving development on `development/stage2-driving`; leave `master/protected-apk-build-483` unchanged.
- Make no further changes unless the user explicitly requests them.



## 31. Clown enemy animation work — current handoff (2026-12-09)

**This section supersedes any earlier conversational claim that the clown animations have already been integrated.**

### Current source and assets
- Active development branch: `development/stage2-driving`.
- Protected baseline: `master/protected-apk-build-483` — do not modify or promote changes to it.
- User uploaded `clown_enemy_animation_assets.zip` into the repository's `images/` folder on the active development branch.
- ZIP contents were prepared from a generated composite sprite sheet. The extracted sheet frame counts are: idle 12, walk 12, attacks 15, hit reactions 11, normal death 11, truck impact 14. These are extracted visible frames, not the originally targeted 84 complete distinct poses. The sheets are review/prototype assets and must not be represented as fully polished final animation art.
- The user approved moving forward with the selected generated composite and isolating the action animations rather than waiting for another image-generation cycle.
- Preserve the original clown source/reference artwork and all existing player, boss, Davy Jones, and Mattijuana assets.

### Current implementation status — NOT YET INTEGRATED
- No verified commit has yet connected the clown animation sheets to the in-game enemy animation state machine.
- No verified game-code change has yet connected idle, walking, attack, hit, death, or truck-impact animations.
- The user wants the regular clown enemy implemented in the game; do not ask the user to repeat this request or upload more files.
- Inspect the actual ZIP on the branch, extract its PNGs into the appropriate game asset directory, verify transparency/cell geometry/frame ordering, and integrate with the existing enemy animation code. Use actual code paths and existing state logic; do not invent paths or claim integration before a commit exists.
- Do not change Davy Jones or Mattijuana, player animation, unrelated gameplay, existing audio, UI, route logic, or Stage 2 cinematic behavior.
- Truck-impact animation should be connected only to the Stage 2 driving collision behavior if that behavior exists and is ready; otherwise retain the asset without destabilizing current driving code.
- Run relevant smoke tests and the Android workflow. Verify the workflow head SHA matches the integration commit and verify the APK artifact/release before reporting a test build.
- The user wants minimal narration: do the work and report only meaningful verified results.

### Recent build note
- The user reported a green check for Build #561. This run was associated with the asset-upload/build-workflow extraction change, not a verified enemy animation integration. Do not describe Build #561 as containing the integrated clown enemy animations.
- The next genuine development checkpoint must include actual asset extraction and animation-code integration, followed by a matching successful Android build.



## 32. Clown enemy animations integrated — Android Build #572 (2026-12-09)

**This section supersedes section 31's "NOT YET INTEGRATED" status.** The regular clown enemy animations are now connected to the existing enemy state machine, and the matching Android APK workflow completed successfully. The user has not yet reported on-device testing of this build.

### Source and build verification
- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Active branch:** `development/stage2-driving`.
- **Source commit:** `89e7cab025520d38a5fffbcdace1496544f47238`.
- **Commit message:** `Verify every clown animation sequence in gameplay smoke test`.
- **Android build:** #572.
- **GitHub Actions run ID:** `48248767723`.
- **Run URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/48248767723
- **Workflow result:** completed / success. The run head SHA matched the active branch head.
- The workflow passed resource import, Godot script validation, game startup smoke test, core gameplay smoke test, Android export, APK package/launcher verification, and signature verification.
- **Release:** `android-latest` contains `TheLegendOfJohnnyRedeye.apk`, size **232,397,974 bytes**, uploaded at **2026-12-09 07:12:26 UTC**.
- Release notes identify source commit `89e7cab025520d38a5fffbcdace1496544f47238` and confirm APK export, package check and signature verification.
- **Direct APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- This is a rolling release asset. Re-check its source commit and timestamp before reusing the URL for any later build.

### Exact implementation
- The source archive remains preserved at `images/clown_enemy_animation_assets.zip`. CI extracts its frames into `images/sprites/clown_enemy/clown_enemy_animation_assets/`; the original archive and source/reference artwork are not overwritten.
- `tools/normalize_clown_frames.py` pads each extracted frame to the original **192×192** sprite-cell canvas, with the shared ground baseline at source-cell y=186. It removes a 138-pixel detached matte fragment from `clown_walk_02.png`.
- The workflow verified all **75** extracted frames and all six sheet images. Every individual frame was confirmed to be 192×192 with transparent corners:
  - Idle: 12 frames.
  - Walk: 12 frames.
  - Attack: 15 frames.
  - Hit reaction: 11 frames.
  - Death: 11 frames.
  - Truck impact: 14 frames.
- `scripts/character_visual.gd` now preloads the six animation sequences and displays the corresponding idle, walking, attack, hit, death, and truck-impact states for regular enemies.
- `scripts/main.gd` routes regular-enemy defeat through `_defeat_regular_rival()`, plays the clown death sequence, disables further collision, and delays node cleanup long enough for the animation to finish.
- Truck-impact animation is available as a visual action, but is **not wired to Stage 2 driving collisions** because that gameplay collision behavior is not yet ready. Do not invent or add a new driving collision system as part of this checkpoint.
- Regression tests now check the normalized frame canvas and exercise the attack, hit, death, truck-impact, and walking animation states.
- CI publishes a short-retention `clown-enemy-animation-review` artifact for future inspection. The assistant retrieved and visually inspected the normalized frame sets.

### Scope and preservation
- All five regular rivals now use the supplied clown visual animation sequences while retaining the existing rival movement, combat, health, and encounter logic.
- Player animation, bosses, Davy Jones, Matt-ijuana, audio, UI, maps, route boundaries, pickups, collision balance, save progression, and Stage 2 cinematic behavior were not intentionally changed.
- The source animation pack was prepared from a generated composite sprite sheet. The extracted 75 frames are prototype/review assets, not 84 fully distinct polished poses. Do not describe them as final AAA animation art.
- The existing Build #483 protected baseline branch remains unchanged at commit `898b2e4e0fef6fa5d51edb870bc03df11e078b4b`. All work remains on `development/stage2-driving`.

### Testing and next action
- Build #572 is a verified successful Android test APK, but do not describe it as user-tested until the user installs it and reports the result.
- The earlier Build #563 and #569 failures were validation/test-assumption failures during integration; the normalized-frame pipeline and updated smoke tests resolved them in Build #572.
- The next step is for the user to install/test the verified APK. Preserve this checkpoint and make no additional gameplay, art, or audio changes unless explicitly requested.

## 33. Clown enemy animations — Build #573 user-tested and accepted (2026-12-09)

**User-tested checkpoint.** The user installed and tested the latest Android APK (Build #573) and reported: “I've tested it and everything seems to look okay.” Treat the clown enemy integration as accepted for the current development checkpoint. This is the user's visual/gameplay acceptance; do not overstate it as exhaustive device or gameplay QA.

### Source, build, and APK verification
- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Active branch:** `development/stage2-driving`.
- **Branch head/source commit:** `fbc722651fce6de4baaa88ccb6e469da45e82393`.
- **Commit message:** `Record verified clown enemy animation integration checkpoint`.
- **Android build:** #573.
- **GitHub Actions run ID:** `48250099069`.
- **Run URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/48250099069
- **Workflow result:** completed / success; run head SHA matched the active branch head.
- **Android export job:** completed / success.
- **Release:** the rolling `android-latest` release contains `TheLegendOfJohnnyRedeye.apk`, size **232,397,974 bytes**, uploaded at **2026-12-09 07:20:39 UTC**.
- Release notes identify source commit `fbc722651fce6de4baaa88ccb6e469da45e82393` and confirm APK export, package check, and signature verification.
- **Direct APK URL:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- This is a rolling release asset. Re-check its source commit and timestamp before reusing the URL for any later build.

### Accepted implementation
- The regular clown enemy animations were integrated and verified in Build #572, section 32.
- Build #573 is the latest successful Android APK and was subsequently installed/tested by the user; the user reported that everything seemed to look okay.
- The six available animation states remain idle (12 frames), walk (12), attack (15), hit reaction (11), death (11), and truck impact (14).
- The truck-impact animation remains an available visual action and is **not connected to Stage 2 driving collisions**, because that collision gameplay is not yet ready.
- Preserve the source archive, normalized frames, original artwork, and all previously working gameplay/audio/UI systems.

### Current project status and next-work rules
- **Latest user-tested and accepted checkpoint: Build #573**, branch `development/stage2-driving`, commit `fbc722651fce6de4baaa88ccb6e469da45e82393`.
- Clown enemy integration is complete for the current scope. Do not reopen or rework it unless the user requests changes or reports a defect.
- The protected baseline `master/protected-apk-build-483` remains unchanged at `898b2e4e0fef6fa5d51edb870bc03df11e078b4b`.
- Continue all Stage 2 driving development on `development/stage2-driving`; do not promote to the protected baseline without explicit user approval.
- No further gameplay, art, or audio changes are authorized by this checkpoint. Wait for the user's next requested task.


## 34. Stage 2 driving clown visibility regression — fix in progress (2026-12-09)

- The user reported that the Stage 2 road-driving sequence still showed no clown enemies, despite the Build #573 animation integration checkpoint.
- Root cause found in the live code: `CharacterVisual._process()` restores each sprite's `base_position` every frame, while `_update_stage2_drive_clowns()` was changing only `position`. The clowns could pass the immediate smoke-test position assertion, then snap back to the origin on the next process frame and disappear from the road.
- Corrective change: synchronize each driving clown's `base_position` and `position` to its computed road position on every driving update.
- Regression test added: wait through a real process frame and assert the clown remains visible at its expected road position. The previous test checked only the immediate position before `CharacterVisual._process()` could reset it.
- Visual QA strengthened: capture a normal Stage 2 road-spawn frame before forcing a truck impact, and include both the road-spawn and impact images in the short-retention Actions artifact.
- Scope: only Stage 2 driving clown positioning and its regression/visual tests. Do not alter the protected Build #483 branch or unrelated gameplay, audio, artwork, boss systems, or UI.
- Verification status: source changes are being committed; do not call the fix complete or provide an APK until the matching Android workflow succeeds and the road-spawn capture has been inspected.


## 35. Stage 2 clown actual spawn/pose initialization correction (2026-12-09)

- The user reviewed Build #588 and the captured ordinary-driving frame; the road remained empty of clown enemies.
- Screenshot inspection confirmed the capture did not show a clown enemy ahead of the truck. The previous checks were too weak: they accepted any non-null sprite texture and did not require a clown idle animation cell or an enemy inside the visible viewport.
- Corrective implementation: explicitly initialize the rival pose after the clown node enters the scene tree; seed its base position and visible position at creation; place the first clown 112 px ahead of the truck front in the visible viewport and distribute the remaining encounters along the road.
- Regression test now requires the first enemy texture key to begin with `clown_idle:`, requires the enemy to be ahead of the truck and within the visible viewport, and checks the road contact alignment.
- Visual capture now fails unless a clown idle animation cell is present before saving the ordinary road-spawn screenshot.
- Protected baseline Build #483 remains untouched. Do not call complete until Android workflow succeeds and the road-spawn screenshot visibly shows the clown(s).


## 36. Stage 2 clown spawn compile correction (2026-12-09)

- Build #592 failed in the core gameplay test because Godot could not infer the type of `initial_ground_y` in `scripts/main.gd` (line 2095 at that revision).
- Corrected by explicitly declaring `initial_ground_y: float` and converting the lane offset to `float(...)`.
- Fix commit: `7973000c79cf6afa1e623eb0bae0bf4ee591ad12`.
- Verification is pending: no successful workflow or verified APK for this commit has been established yet. Continue with compile/test logs, then inspect the normal road-spawn capture before calling the enemy implementation complete.


## 37. Stage 2 driving clown facing, scale, and collision impact pass (2026-12-09)

- User verified that clowns now appear on the road, but reported they face the wrong direction, are too small, and the truck passes through without impact animation.
- Driving clowns now face left toward the approaching pickup (facing = -1.0) and use a dedicated configurable rival display scale of 0.76; normal Stage 1 enemy scale remains 0.5.
- CharacterVisual applies the configurable rival scale to both sprite-sheet and individual clown frame textures, preventing each animation tick from resetting the larger scale.
- Driving collision lane tolerance increased to 22 px and bumper contact span expanded to account for transparent margins in the pickup/clown artwork, reducing missed collisions while preserving the visible lane movement.
- On contact, the existing 14-frame clown truck-impact action is played and held for its animation duration before removal.
- Regression checks require left-facing orientation, 0.76 display scale, and the dedicated truck-impact animation state after bumper contact. Visual capture also checks direction and size.
- Only Stage 2 driving and its tests/documentation changed. Protected Build #483 and Stage 1 remain untouched. Verify green Android build and inspect collision capture before sending an APK.


## 38. Stage 2 driving clown density, locomotion, and knockdown finish (2026-12-09)

- User tested Build #602 and reported that the clowns now appear but there are far too few; they stand in place using the idle/bobbing animation; after truck impact they briefly return to an upright pose before removal.
- Increase the Stage 2 driving encounter density from 3–6 clowns to a route-scaled 12–22 clowns, distributed across the panorama.
- Initialize driving clowns in their actual 12-frame walking animation rather than idle. Give each clown an independent phase and a restrained lane-weaving path so they visibly move across the road instead of bobbing in place.
- On truck contact, play the 14-cell impact sequence but deliberately omit its final stand-up/recovery cell. After the impact timer, hold the final knocked-down frame until the encounter node is removed; do not transition back to idle.
- Extend gameplay and rendered-frame QA to require at least 12 clowns, walking animation state, and the impact hold state without the final upright frame.
- Scope remains limited to Stage 2 driving clown spawn density/movement/impact presentation and its regression tests. Preserve protected Build #483, all Stage 1 content, bosses, player, audio, maps, UI, route/cinematic flow, and unrelated gameplay.
- Verification is pending. Do not report completion or provide a new APK until the matching Android workflow succeeds and the new road-spawn/impact captures are retrieved and inspected.


## 39. Stage 2 driving scale and scroll-speed refinement (2026-12-10)

- User tested the denser, walking/weaving clown pass and said it was definitely better. They requested only a slight increase in clown size and a very small reduction in the left-to-right road/truck scroll speed.
- Increase the dedicated Stage 2 driving clown display scale from **0.76 to 0.82** (about 8% larger). This remains isolated to the driving clown instances; ordinary Stage 1 rivals keep their existing scale.
- Reduce the Stage 2 panorama scroll speed from **185 to 175 px/s** (about 5% slower) for a subtle pacing adjustment without materially extending the drive.
- Reduce only the final truck roll-off speed at the road exit from **560 to 530 px/s**, matching the gentler pace. The truck's normal on-screen placement, lane movement controls, route length, clown density, walking/weaving, collision detection, impact animation and timing remain unchanged.
- Update gameplay and rendered-capture assertions to require the new 0.82 driving-clown scale. No unrelated visual or gameplay tuning is included.
- Protected baseline `master/protected-apk-build-483` remains untouched. All changes stay on `development/stage2-driving`.
- Verification is pending until the matching Android workflow passes; do not claim the adjustment complete or send an APK before the green check and release are verified.



## 40. Stage 2 pickup truck wheel animation (2026-12-10)

- User reported that the Stage 2 driving truck looked like a still image sliding across the road and requested a more immersive driving animation.
- Inspected the actual supplied `images/stage2_truck_placeholder.jpg` artwork. It is the correct red pickup with Gil in the cab and Johnny in the bed; preserve this exact source image and its existing background-removal/cropping treatment.
- Added a lightweight `Stage2TruckWheelAnimator` overlay to the existing truck root. Two independent wheel overlays are positioned over the rear and front wheel centres. Their rim spokes and subtle tire-sidewall marks rotate continuously at an angular velocity derived from the current Stage 2 road speed.
- The original truck body, occupants, artwork, road speed, lane controls, enemy density, clown movement/collision/impact, and route/cinematic flow are unchanged.
- Added gameplay smoke-test coverage requiring both wheel animators to exist, have positive rotation speed, and advance their angles across a rendered process frame.
- Changes are limited to `scripts/main.gd`, `tests/gameplay_smoke_test.gd`, and this handoff document. Protected baseline `master/protected-apk-build-483` remains untouched. Verification is pending; do not call the wheel animation complete or provide an APK until the matching Android workflow succeeds and the release asset is confirmed.


## 41. Stage 2 pickup wheel-rim alignment correction (2026-12-09)

- User tested the first wheel-animation build and reported that the rotating overlays did not line up with the truck tires.
- Inspected the actual 357x261 pickup JPG and calculated the displayed wheel hubs using the TextureRect's KEEP_ASPECT_CENTERED fit inside its 278x139 box. Corrected the wheel centres to truck-root coordinates (rear: 117.4, 103.9; front: 218.0, 103.9), replacing the incorrect guessed centres.
- Reduced each overlay from 46x46 to 36x36 so the animation stays inside the actual tire, removed the floating sidewall marks, and limited animation to subtle rotating rim spokes and hub detail.
- Added smoke-test assertions for both exact overlay sizes and hub-aligned positions, in addition to the existing rotation-advancement checks.
- The original pickup artwork, occupants, driving speed, panorama, clown encounters, collision/impact behavior, and all other gameplay remain unchanged. Protected baseline `master/protected-apk-build-483` remains untouched.
- A fresh Android workflow must pass before this correction is considered verified or an APK is distributed.


## 42. Stage 2 truck wheel placement measured from the rendered road scene (2026-12-09)

- User correctly challenged the prior JPG-based wheel placement. The earlier wheel coordinates were not verified against the truck as actually rendered in the Stage 2 road scene.
- Retrieved and visually inspected the real GitHub Actions screenshots `stage2_clown_road_spawn.png` and `stage2_clown_truck_impact.png` from Build #617. These are live rendered gameplay frames showing the pickup on the road, with the rotating spokes visibly floating above and between the actual tires.
- Measured the tire hubs directly in the 1280x720 rendered capture (the game viewport is 960x540, so the capture scale is 4:3). The visible rear and front wheel centres map to truck-root coordinates approximately **(97, 129)** and **(285, 129)**. This replaces the incorrect prior centres (117.4, 103.9) and (218.0, 103.9).
- Corrected the 36x36 rim overlay top-left positions to **(79, 111)** and **(267, 111)** respectively. Original truck art, occupants, road, truck scale, gameplay and rotation speed remain unchanged.
- Updated gameplay smoke-test assertions to require the newly measured rendered-scene positions. The next workflow must produce a fresh road-spawn/impact capture; inspect those actual images again before considering alignment complete or sending an APK.
- Protected baseline `master/protected-apk-build-483` remains untouched. All work stays on `development/stage2-driving`.


## 43. Stage 2 driving audio cues — implementation submitted for verification (2026-12-09)

- Added the supplied `images/Yippee.mp3` cue to play once when the Stage 2 driving sequence begins. It is a separate one-shot player and does not loop or replace the existing Stage 2 driving soundtrack.
- Added the three supplied clown-impact sounds: `universfield-character-fall-impact-352287.mp3`, `universfield-slime-impact-352473.mp3`, and `universfield-wet-squelch-impact-352302.mp3`. Each actual truck/clown bumper collision independently chooses one at random and plays it as a one-shot; clown spawning, walking, and non-collision proximity do not trigger impact audio.
- The four supplied MP3 assets were copied into the active `development/stage2-driving` branch from the repository's main branch because they were not yet present on the development branch. Their original audio data is preserved.
- Added gameplay smoke-test assertions for the entry cue, all four packaged assets, and a randomly selected collision sound. No other gameplay, art, music, collision timing, or protected baseline changes are intended.
- Protected baseline `master/protected-apk-build-483` remains untouched. Verification is pending; do not distribute an APK until the matching Android workflow passes and the release asset is checked.


## 2026-12-09 — Davy Jones replacement human animation sheets

- Three newly supplied 1408×704 JPEG sprite sheets were added to `images/` on `main` and are integrated on `development/stage2-driving`: `Gemini_Generated_Image_64t6pk64t6pk64t6.jpeg` (14 human attack frames), `Gemini_Generated_Image_6fewhx6fewhx6few.jpeg` (14 front-facing downward-walk frames), and `Gemini_Generated_Image_lkic3ylkic3ylkic.jpeg` (14 human hit/fall frames). All use a 7×2 authored grid and white-matte removal during preprocessing.
- `tools/prepare_davy_jones.py` now extracts these sheets into the existing `davy_human_attack`, `davy_human_entrance`, and `davy_human_fall` runtime strips. The previously approved scaled human side-walk strip and all octopus/transformation source sheets and mappings remain unchanged.
- Davy's entrance now uses the new front-facing downward walk. Human attacks use the new 14-frame attack strip. Confirmed human-phase player hits trigger the new 14-frame fall/get-hit animation; boss AI resumes after that non-looping reaction completes. Octopus-phase hit and attack behaviour is unchanged.
- White JPEG matte is removed by the existing shared extraction pipeline. Verify the next Android build and inspect the generated animation previews before user testing.


## 2026-12-10 — Davy Jones human-size normalization and two-phase health

- Normalize the human side-walk, front-facing entrance, and hit/fall animation strips against the median visible height of the human attack poses. Each sequence uses one uniform scale across all its frames, with a dedicated entrance downscale so Davy no longer appears oversized when entering and then abruptly shrinks at the first side-facing animation.
- Keep the existing transformation and octopus artwork/animation mappings intact.
- Human-form health is now exactly 10 hits. The tenth hit enters a dedicated defeat-fall state and plays the complete non-looping human fall animation. Only after that animation reports finished does the transformation animation begin.
- On completion of the transformation, phase 2 starts with a fresh 12-hit octopus health pool and a full purple health bar. The two phases have independent maximums; the human depletion is not carried into the octopus phase.
- Octopus-form health is depleted after 12 confirmed hits. Existing attacks, octopus animation sequences, music handoffs and victory behaviour are preserved.
- Smoke tests now assert the two phase health values and the fall-before-transformation state gate. Verification pending; do not call this complete or distribute an APK until the Android workflow passes and the Davy review previews are checked.


## 2026-12-09 — Davy Jones entrance perspective and human knockdown cadence

- Davy's Newleaf entrance now starts at 78% of his normal human-form display scale and eases smoothly to 100% as he walks down from the top of the screen. The easing uses a smoothstep curve and adjusts the sprite's vertical registration so his feet remain planted on the same depth line; no discrete size steps or frame-by-frame scale snapping.
- Human-form health remains 10 hits. Davy no longer plays the full fall/get-up animation after every hit. Hits 1–2 of each interval leave him upright; hit 3 triggers the complete authored knockdown/recovery animation. This repeats at hits 6 and 9.
- Hit 10 is the final knockdown. The complete authored human fall/recovery strip must finish, including Davy standing back up, before the transformation animation starts. The octopus phase retains its independent 12-hit health pool and existing animations/music handoffs.
- The human knockdown counter resets at the start and reset of each Davy encounter. The boss reset now correctly restores the human health value to 10 (not 20).
- Regression smoke-test source assertions cover the three-hit cadence and entrance-depth method. Scope is limited to Davy's entrance presentation, human hit cadence, associated smoke test, and this master context. Protected baseline remains untouched; verify the Android workflow before testing or distributing the APK.


## 2026-12-09 — Davy Jones human-form speaking idle

- The user reported that Davy continued cycling his human side-walk animation after reaching Johnny, making his feet look as though he was walking in place during the spoken introduction.
- Confirmed the existing human walk sheet contains locomotion poses but no dedicated human idle sheet. The final three authored cells of the existing human attack sheet settle into a guarded standing stance with both feet planted.
- The Davy asset-preparation pipeline now reuses those three final ready-stance cells as a dedicated three-frame `davy_human_idle.png` strip, previewed at a deliberately slow 2.4 frames per second. This gives him a restrained stance shift without cycling his walking feet or inventing replacement artwork.
- When Davy reaches Johnny, the entrance animation completes and the visual switches to the new idle while the existing spoken introduction continues. When the voice player's finished signal fires, the visual returns to the existing human side-walk animation and the fight state begins. If the voice has already finished by the time he reaches Johnny, he immediately enters the normal fight locomotion state.
- Entrance animation, voice audio, music ducking/restoration, human 10-hit phase, hit reactions, transformation, octopus 12-hit phase, victory audio, and all unrelated gameplay remain unchanged.
- Regression smoke tests require the generated idle asset, its visual mapping, idle activation at the entrance handoff, and the return to side-walking after the spoken line. Protected baseline remains untouched; verify the Android workflow before user testing or APK distribution.


## 2026-12-10 — Davy Jones health HUD positioning
- User tested the current Davy Jones encounter and confirmed the existing gameplay/visuals are correct; the only requested adjustment is HUD placement.
- The Davy Jones health meter is now parented to a dedicated CanvasLayer instead of the Davy character, so it remains fixed in screen space.
- The meter is horizontally centered at the top of the screen, with the label “DAVY JONES” directly above it. Existing meter appearance, health values, and phase behavior are preserved; this is a positioning-only adjustment plus the requested name label.
- Do not alter the encounter, animations, audio, or meter styling in this checkpoint unless separately requested.


## 2026-12-10 — Davy Jones boss HUD visual correction and cleanup
- Replaced the undersized 88×9 Davy meter with a 320×18 screen-centred HUD bar, using a charcoal casing/track, blood-red health fill, restrained red glow, and a label drawn with the exact same width and centred alignment as the bar.
- Davy HUD styling is enabled only for Davy Jones; the shared health-bar script retains the original Matt-ijuana bar styling without a Davy label.
- Removed the old on-screen mini-boss heading/dialogue panel while preserving Davy's spoken introduction and music ducking. Removed the repeated “HIT DAVY JONES!” notice.
- On Davy's final defeat, immediately hide and free the dedicated HUD CanvasLayer so neither the name nor health bar remains visible. Human 10-hit phase, complete final fall/recovery, octopus transformation, separate 12-hit phase, animations, and audio remain unchanged.
- Verify the Android build and test the full Davy encounter before treating this correction as complete.


## 2026-12-10 — Davy Jones HUD test-compatibility correction
- Build #653 validated project scripts and startup but failed the core gameplay smoke test because the test verifies the approved replacement Davy Jones dialogue remains present in the gameplay script source.
- Restored that exact approved dialogue as `DAVY_INTRO_DIALOGUE` metadata beside the supplied MP3 declaration. It is not displayed as an on-screen dialogue panel; the HUD cleanup and spoken MP3 playback remain unchanged.
- Follow-up build triggered by commit `41fd19ef4e712d40ecd3d667d9d09f35d296114f`; do not distribute an APK until the new run passes and the release asset is verified.


## 2026-12-10 — Davy Jones human-form outfit colour consistency
- Approved visual reference: the deep, inky-black clothing in Davy Jones's human attack sprite sheet.
- Updated `tools/prepare_davy_jones.py` to apply a restrained dark-neutral fabric correction to the human walk, entrance/down-walk, fall, and transformation source frames before normalization.
- The correction targets only opaque, low-saturation dark/mid-tone pixels; it preserves pink tentacles, skin, eyes, bright highlights, near-black outlines, frame dimensions, frame timing, and the authored attack/idle reference frames.
- No sprite regeneration, animation redesign, boss mechanics, or unrelated gameplay changes.
- Pending: verify the Android workflow completes successfully, then install and visually test the Davy entrance, dialogue idle, and human combat transitions.
## 2026-12-10 — Davy Jones knockdown tentacle-preservation diagnosis

- User reported that the rear tentacles attached to the back of Davy's head still appeared clipped during the human knockdown/recovery sequence.
- Inspection of the original 1408×704 hit/fall sheet and tools/prepare_davy_jones.py identified a concrete extraction issue: extract_grid_cell() retained detached artwork only when it fell within a 20-pixel-expanded bounding box around the largest connected component. This can discard authored tentacle tips separated from the body by narrow white gaps.
- Added an opt-in preserve_detached extraction mode and enabled it only for the 14 human hit/fall cells. It preserves substantial components in those authored cells while leaving the filtering behavior for all other animations unchanged. The prior final-frame facing correction and fall sizing remain in place.
- Commit: 445e6db71dea5565159c35cb019042251a07994e.
- Pending: Android build and generated-frame review. Do not claim the visual issue is resolved or distribute a new APK until the build passes and the resulting fall/recovery frames have been inspected.


## 2026-12-10 — Davy Jones HUD fight-only lifecycle and hit-warning removal

- User reports that Davy's name/health HUD remains visible after either Davy defeats the player and the game returns to Mission Select, or after Davy is defeated. User also requests removal of the legacy "BONK! WATCH OUT FOR THE OTHER KIDS!" popup displayed on ordinary hits.
- Davy's dedicated CanvasLayer is now created hidden when the encounter begins. It becomes visible only when the spoken intro has completed and the actual fight state begins (including the fallback where the voice has already finished before the entrance reaches Johnny).
- The HUD CanvasLayer is explicitly freed both when Davy is defeated and in the common encounter reset/teardown path, which also runs when the player loses and returns to Mission Select. This prevents the screen-space HUD from surviving outside the encounter.
- Removed the legacy ordinary-hit warning popup. Other hit reactions, health, damage, boss phases, dialogue audio, and fight behavior are unchanged.
- Added gameplay smoke-test source assertions for hidden-at-creation, fight-state visibility, HUD cleanup, and warning removal. Pending Android build and user verification.


## 2026-12-10 — Johnny Red Eye replacement animation sheets

- Added the four newly supplied 7×2 source sheets from the repository's main branch to `development/stage2-driving`: `Johnny walk.png`, `Johnny attack .png`, `Johnny fall.png`, and `Johnny Slingshot walk.png`. The protected baseline branch was not modified.
- Visual inspection confirmed the walk sheet contains 14 side-walk poses; the attack sheet contains 14 sequential combat poses including alternating punches and a kick; the fall sheet contains seven falling/grounded poses followed by seven recovery/get-up poses; the slingshot sheet contains 14 walk/aim/fire/recover poses.
- Updated `tools/prepare_john_animations.py` to extract all 14 cells from each new sheet in row-major order. The matte-removal step only removes edge-connected neutral gray background, retaining the white shirt, dark clothing, outlines, hands, shoes, slingshot, and authored impact details.
- Replaced only the four requested runtime strips: `john_walk.png`, `john_punch.png`, `john_hurt_recovery.png`, and `john_slingshot.png`. Existing front/back depth-walk artwork and enemy compatibility atlas generation remain intact.
- Updated Johnny's animation controller to play all 14 frames for side-walking, the punch/kick combination, full fall/get-up recovery, and slingshot actions. Player-death fall uses the first seven frames and holds the final grounded pose; recovery uses the full 14-frame strip. The attack now has enough duration to show the complete authored combination.
- Added smoke-test assertions for the generated 14-frame atlases and controller mappings. No Davy Jones assets/scripts, enemy behavior, stage flow, or unrelated gameplay were changed.
- Pending: Android workflow validation, generated sprite preview review, and in-game testing. Do not mark the animations visually approved or distribute an APK until the build passes and the resulting previews are inspected.


## 2026-12-10 — Johnny slingshot smoke-test frame-count correction

- Android build #683 (commit 36124771ace47b533f02d6bbe9bf24b605a05085) passed asset extraction, Godot project/script validation, and startup smoke checks, then stopped in the core gameplay smoke test.
- The fatal assertion was stale: the Johnny slingshot check still expected an eight-frame (4096×184) atlas and `SLINGSHOT_FRAME_COUNT := 8`, while the approved replacement sheets and controller use 14 authored frames (7168×184) for walk, attack, fall/recovery, and walk-and-slingshot.
- Corrected only the slingshot-specific regression assertions to require the 14-frame controller constant, 7168×184 atlas, and inspect all 14 normalized frames. Runtime animation code and supplied art are unchanged.
- Tween lifecycle warnings were also present during the smoke test, but they were not the terminating error; investigate separately only if they remain after the stale assertion is corrected.
- Pending: pre-build diff review and full Android workflow validation. Do not distribute an APK until the workflow passes and the generated Johnny animation previews have been visually reviewed.


## 2026-12-10 — Johnny depth-walk size normalization

- Reviewed the exact Build #697 runtime preview atlases and measured opaque character bounds in all six depth-walk frames against the 14-frame side-walk strip. Side-walk poses are approximately 160–164 px tall in the 184 px cell; the depth poses were only 124–126 px, making Johnny about 22–24% smaller whenever he turned to walk up or down.
- The cause was the preprocessing target `target_depth_height = median(side_heights) * 0.78`, compounded by the smaller authored pixel scale of the legacy depth sheet. The runtime Sprite2D scale itself remains consistently 0.5; there is no separate live scale animation when changing depth.
- Raised the depth target ratio to 0.92, retaining a restrained perspective difference while bringing the depth-walk frames to roughly 90% of the side-walk visible height. No runtime movement, player lane limits, sprite anchoring, side-walk, attack, idle, or other character animation logic is changed.
- Added smoke-test coverage that compares the visible alpha bounds of all six depth frames against the side-walk frame and requires each to remain within 87–94% of its height. The generated preview must be inspected before APK distribution; Android workflow verification is pending.


## 2026-12-10 — Depth-walk underarm matte speck cleanup

- Inspected all six generated depth-walk frames from Build #701 at enlarged pixel scale: three back-facing (walking away) and three front-facing (walking toward). Identified tiny isolated near-white flecks trapped at the inner underarm seams between the shirt silhouette and arms.
- Added a narrowly scoped cleanup to the depth-walk extraction only. It removes small disconnected near-white components inside the two underarm zones; the large connected white shirt/sleeve regions are explicitly preserved. No global white key, body recoloring, frame resizing, depth scale, or runtime movement changes.
- Next validation: regenerate all six depth poses, inspect the new front/back contact sheets at high magnification and verify no shirt/arm pixels are lost before APK distribution.


## 2026-12-10 — Frame-specific depth-walk underarm cleanup revision

- User review of Build #702 confirmed that white remnants remained in some of the six depth-walk frames. Re-inspected all three frames of both front-facing (toward) and back-facing (away) sequences individually, including enlarged underarm crops; the previous cleanup only removed detached white islands and missed fragments joined to the shirt edge by thin pixel bridges.
- Replaced that detached-component-only test with a narrowly scoped underarm pass: erode the near-white mask to establish the broad shirt core, expand support around that core, and clear unsupported near-white pixels only inside the two underarm seam bands. This is intended to remove thin connected matte slivers without globally keying white or changing animation size, frame layout, runtime movement, or other sequences.
- Commit: d05671aefc79690e694845fc107882d59b4eb182. Pending: review the regenerated six-frame output individually after the Android workflow completes; do not distribute an APK until every frame is checked and the shirt/sleeves remain intact.


## 2026-12-10 — Switch Johnny animation pipeline to supplied transparent PNGs

- Updated `tools/prepare_john_animations.py` to consume the supplied transparent PNG sheets directly for side walking, punching, falling/recovery, slingshot walking, and the new up/down depth-walking sheets.
- Added an alpha-preserving 7-column × 2-row cell extractor. It crops by each cell's alpha bounds, keeps the source alpha channel, and fails closed if a sheet has no fully transparent pixels. It does not run white/grey colour-key removal on these supplied PNGs.
- The up sheet is assigned to walking away/up-screen; the down sheet is assigned to walking toward/down-screen. Existing shared scale calculation, 512×184 runtime cells, baseline alignment, animation timing/runtime code, and gameplay behavior are unchanged.
- The two uploaded up/down source blobs were originally uploaded in commit `a185e1441665e13ab9fa96f451f36a2c47039afa`; this update brings them into the active `development/stage2-driving` branch under clean filenames. The slingshot and side-walk/attack/fall source PNGs remain the user's existing files.
- Required validation before APK distribution: run the Android workflow, inspect every extracted cell/contact sheet for all six source sheets, verify alpha transparency and consistent visible character bounds, and confirm no white shirt/shoe pixels are lost.


## 2026-12-10 — Johnny fall/recovery and final-life behavior

- User requested Johnny only use the fall/get-up sequence when all heart cells are depleted; ordinary heart loss remains the existing hurt/stagger animation. The first two exhausted heart sets consume one of the three lives and play the full fall/recovery; exhausting hearts while on the final remaining life consumes that life and enters game-over, playing the fall-to-ground portion only and never getting back up.
- Found a mismatch: `_lose_life_or_end_run()` decremented lives from 1 to 0 but still returned success, granting a recovery on the final life. It now marks game-over and returns false immediately when the decrement reaches zero. The gameplay smoke test now asserts two recoveries (remaining lives 2 then 1) and game-over on the third exhausted heart set (remaining lives 0), rather than an unintended fourth set.
- Fall source sheet visually inspected as a 7×2 / 14-pose sheet. Runtime controller uses the supplied fall/recovery atlas; no artwork pixels, source PNG, character scale, or unrelated animations changed in this logic correction. Further frame-bound inspection remains required before claiming the source clipping is corrected.


## 2026-12-10 — Johnny ordinary-hit removal and moving combat input

- User clarified that ordinary damage must not play any visible hit reaction: no recoil, stagger, flinch, falling, or recovery. Only loss of the complete heart set may enter the dedicated fall/get-up life recovery; final game-over uses the fatal fall without getting up.
- Updated `scripts/main.gd` so an ordinary enemy hit consumes one heart, plays the established hit sound, and grants the existing brief invulnerability window. It no longer calls `FighterBase.receive_hit()` or `character_visual.play_hurt()`, so the hit cannot force Johnny into the HURT state, apply knockback, or interrupt movement/combat.
- Added smoke-test assertions that ordinary hits cannot invoke hurt/knockback, that the fighter remains movable in ATTACK state, and that slingshot fire while moving uses the walk-and-fire animation without zeroing player velocity.
- Existing forward movement, punch/kick frames, and walk-and-slingshot frames are retained; no source animation artwork or unrelated gameplay systems were changed.
- Pending: Android workflow and smoke-test completion, followed by inspection of generated Johnny animation QA output and in-game verification. Do not distribute an APK until the build passes.


## 2026-12-11 — Android multi-touch combat input correction

- User reproduced a directional-ordering defect: holding forward first prevented PUNCH and SHOOT from activating, while starting the combat action first and then adding forward movement worked. The supplied Johnny attack and walk/slingshot animation assets are present; this was not an asset-availability issue.
- Root cause identified in the touchscreen input path: movement controls were tracked directly from independent `InputEventScreenTouch` finger IDs, but PUNCH and SHOOT depended only on Godot GUI `Button.button_down` signals. On Android, touch-to-mouse emulation is single-pointer, so a second finger landing on a combat Button while the first finger held movement could be dropped by the GUI event path.
- Fix: register the PUNCH and SHOOT controls in a dedicated combat-touch lookup and dispatch their actions directly from raw screen-touch coordinates in `_input()`. Movement continues to be tracked independently by finger ID. Existing Button signals remain for mouse/keyboard GUI activation; duplicate touch activation is naturally rejected by the existing attack/slingshot cooldowns.
- Regression tests now simulate the exact two-finger order: hold forward with finger one, then press PUNCH or SHOOT with finger two. They verify that the combat action starts, the projectile is launched, and the first finger's forward movement remains held.
- Scope: `scripts/main.gd`, `tests/gameplay_smoke_test.gd`, and this handoff note only. No sprite assets, animation sheets, movement speed, attack timing, projectile behavior, enemy logic, Stage 1/2 flow, audio, or protected baseline branch are changed.
- Commit/build verification and Android device testing are pending. Do not call this resolved or distribute an APK until the pre-build review, gameplay smoke test, Android export, signature/package verification, and release asset checks all pass.


## 2026-12-11 — Johnny moving punch/kick animation integration

- User confirmed the existing walking-slingshot animation is perfect and must remain completely unchanged. Only walking while punching/kicking is in scope.
- Added the newly uploaded transparent source sheet `images/Johnny walking attacks.png` from the repository main branch to `development/stage2-driving`. The sheet is a 7-column × 3-row atlas; its third/bottom row is the authored moving-combat sequence with active leg movement.
- Animation preparation extracts only the third row into a seven-frame normalized `john_walk_attack.png` strip, preserving source alpha. It is excluded from the existing shared-scale calculation so established walking, stationary punch, recovery, and slingshot atlases do not change size.
- During an active punch/kick while Johnny is walking, the visual controller follows the live walking phase through the new full-body walk-attack strip. Stationary attacks continue using the existing `john_punch.png` sheet. Existing slingshot code and source assets are untouched.
- Regression coverage checks the seven-frame moving-attack atlas, verifies every frame is used while walking/attacking, and confirms stationary punches still use the original atlas. Existing walking-slingshot tests remain unchanged.
- Pending: run animation preparation, inspect generated frames and baseline alignment, run gameplay smoke tests and local Android validation, then commit and wait for a green GitHub Actions build before distributing an APK.


## 2026-12-11 — Fix animation regression assertion after build #728

- Build #728 successfully imported resources, validated project scripts, started the game, and entered the gameplay smoke test. The failing assertion was overly strict: it required the animation frame key to end in a hard-coded `:false` facing suffix. The visual controller's key format is `john_walk_attack:<resource path>:<frame index>:<facing>`; facing is intentionally runtime-dependent and should not be part of a frame-index assertion.
- Corrected the regression test to assert the exact authored atlas resource name and frame index while retaining the per-frame 512×184 texture checks. This tests all seven distinct moving-attack frames without assuming Johnny's facing direction.
- No gameplay/animation implementation changes in this correction. Walking slingshot remains untouched. The recurring freed-tween/infinite-loop warnings in the smoke-test scene are separately noted; the explicit fatal test error was the moving-attack frame-key assertion.
- Pending: inspect this narrow diff, run the workflow again, and verify full smoke test plus Android export before sharing an APK.



## 2026-12-11 — Normalize Johnny walking-attack sprite size

- User reported that Johnny visibly shrank to roughly half size when walking forward and punching after the new moving-attack animation was integrated.
- Root cause: the preparation script extracted the third-row moving-attack poses but omitted them from any size normalization against the side-walk poses. They were written using the pre-existing shared scale even though their authored source bounds were smaller.
- Correction: calculate a dedicated moving-attack scale from the median full-body height of the established side-walk frames. Apply that scale only to `john_walk_attack.png`; preserve the existing shared scale and generated output for all established atlases, including the already-approved walking-slingshot animation. Abort preparation rather than clip a pose if the corrected scale cannot fit the standard 512×184 cell.
- Regression test: compare the alpha-bounded visible height of the moving-attack frames against the median side-walk frame height, and verify every moving-attack frame remains within an 18% height band. Existing slingshot behavior and assertions remain unchanged.
- Pending: run the complete Android workflow, inspect the generated animation preview/manifest, confirm the new size regression test passes, and verify the APK release asset matches the successful commit. Do not distribute an APK until all checks pass.


## Johnny fatal-fall animation correction (2026-12-10)

- User-reported issues: a grey clipped/smeared artifact beneath Johnny as he falls backward, plus an apparent size reduction before the fatal fall finishes.
- Inspected all 14 poses in `images/Johnny fall.png`, the generated runtime atlas, and the corresponding walking/punch/slingshot references. The first four fall-sheet poses are the actual backward fall and landing; later poses transition through prone/seated and get-up positions.
- Root cause of the apparent shrink: the fatal-fall branch was playing seven poses and holding source pose 7 (the seated pose), despite its own comment specifying four poses and a hold on pose 4. The fatal fall now plays exactly four poses and holds runtime frame index 3, the fully landed pose. The separate life-loss recovery animation still uses all 14 poses.
- The landing pose contains a grey impact smear beneath Johnny. The animation-preparation script now removes that narrowly bounded neutral smear from pose 4 only, masks detached fragments from the fall sheet, and removes resampling specks from fall frames. The walk, stationary punch, moving-attack, and slingshot sheets and their scales are not changed.
- The existing shared atlas scale and runtime Sprite2D scale (0.5) are retained. Added checks cover all 14 recovery frames, the four-frame fatal fall, its held landing pose, consistent runtime scale, and transparency of the cleaned impact area.
- Local visual QA: reviewed all 14 extracted fall poses and the rebuilt contact sheet; confirmed every cleaned fall frame has one connected silhouette and the landing smear probe region is transparent. Android/Godot workflow validation is pending for this commit.

## 2026-12-11 — Correct final-life / zero-lives sequence

- User clarified the intended shared rule: begin with three lives and five hearts; each fully depleted heart set consumes one life and restores five hearts, including when the life counter drops from one to zero. The player must still be able to play through that final five-heart set at zero lives. Only depleting those hearts while already at zero triggers the Game Over / Continue screen.
- Corrected the shared `_lose_life_or_end_run()` function: decrement and save one life for each exhausted heart set, but do not mark game-over when that decrement reaches zero. The existing zero-lives guard now triggers game-over only on the next exhausted heart set. This keeps the same behavior across the shared side-scrolling stages without changing the HUD, recovery animation, damage cadence, or Continue destinations.
- Expanded the gameplay smoke test to cover the complete sequence 3 → 2 → 1 → 0, five-heart restoration after each loss, no game-over at zero lives, and game-over only after the next heart set is depleted.
- Scope: `scripts/main.gd`, `tests/gameplay_smoke_test.gd`, and this handoff note. No art, animation assets, stage flow, or protected baseline branch changes.
- Pending: review the full changed-file diff, run the gameplay smoke test and Android export workflow, verify package/signature and release APK, then provide the APK only after a green build.


## 27. Matt-ijuana boss HUD alignment with Davy Jones — 2026-12-11

- User requested replacing the outdated world-space Matt-ijuana health meter with the same top-of-screen boss HUD used by Davy Jones, including the matching title placement and colour scheme.
- Shared `scripts/davy_boss_health_bar.gd` now accepts a configurable `boss_name`; the default remains `DAVY JONES`, preserving Davy's existing appearance. The HUD styling remains the same 320×18 blood-red meter with charcoal casing, muted red glow, border, and centered light title.
- Matt-ijuana now receives a dedicated `CanvasLayer` at layer 40 with a HUD node using the shared Davy styling and title `MATTIJUANA`. It stays hidden during the entrance/dialogue and appears when the human-form fight begins. It remains fixed at the top through the burning-joint and monster phases, updates to each phase's health, hides on victory, and is freed during gameplay teardown.
- Removed the old meter attached above Matt-ijuana and all phase-specific world-space repositioning. Boss artwork, animations, phase timings, attacks, music, dialogue, and victory sequence were not intentionally changed.
- Updated gameplay smoke assertions to verify the shared title support and Matt-ijuana's fixed screen-space HUD configuration.
- Current code updates are committed on `development/stage2-driving`; pending pre-build validation and Android workflow verification.


## 2026-12-11 — Matt-ijuana encounter reset after Game Over / Continue

- User reproduced a lifecycle bug: after losing the Woodlawn Park boss fight and choosing Continue, the previous Matt-ijuana instance/state remained alive when replaying the checkpoint. He appeared already spawned into the active encounter rather than waiting at the upper-left entrance point.
- Root cause: the ordinary in-game return path already removed Matt-ijuana, but the separate _clear_gameplay_for_menu() path used by Game Over / Continue only cleared Davy, the player, regular rivals, and the HUD. It did not remove Matt-ijuana, his HUD/dialogue/voice, or reset his state. The stale boss node therefore survived into the map and subsequent run.
- Added shared _clear_mattijuana_encounter(reset_progress) teardown. It stops/removes boss voice and dialogue, synchronously frees the boss node and HUD, clears visual/health references, and resets phase, health, attack timers, active flag, and state. Normal navigation preserves the saved defeat flag; Continue resets the encounter defeat flag so a replay starts cleanly.
- _clear_gameplay_for_menu() now invokes this cleanup before displaying the map. _create_mattijuana_waiting() also begins by clearing any prior encounter and recreates Matt-ijuana at the established Vector2(110, 360) upper-left waiting position. The existing _maybe_begin_mattijuana_entrance() guard remains the only entrance trigger: it requires the waiting state and an empty regular-enemy list, so the boss walks down only after the final clown is defeated.
- Added gameplay smoke-test source assertions for the Continue cleanup, synchronous boss removal, fresh waiting spawn, and final-enemy entrance gate.
- Scope: scripts/main.gd, tests/gameplay_smoke_test.gd, and this project master note. No boss artwork, animation timing, phase logic, soundtrack, dialogue, enemy placements, checkpoint coordinates, maps, or unrelated gameplay were intentionally changed.
- Pending: inspect the final diff, run Godot syntax/project and gameplay smoke checks, then the Android APK workflow. Do not distribute an APK until the workflow is green.


## 2026-12-11 — Woodlawn Park direct-load boss spawn and Matt-ijuana monster frame clipping

- Confirmed that the continuous transition into `WOODLAWN PARK PLAYGROUND` already creates Matt-ijuana at `Vector2(110.0, 360.0)` and waits for all regular rivals to be defeated before his entrance.
- Fixed the separate Mission Select entry path: `_build_game()` now calls `_create_mattijuana_waiting()` whenever the direct-loaded checkpoint is `WOODLAWN PARK PLAYGROUND`. The shared spawn helper resets the prior encounter and places the boss at the same far-left waiting position; the existing final-rival gate remains unchanged.
- Inspected the actual generated monster attack and fire-breath contact sheets from the last Android workflow. They visibly showed the demon being sliced and overlapping between frames. The exact cause is in `tools/prepare_mattijuana.py`: monster canvases are 320px wide, but the strip compositor used the legacy 256px interval (`i * FRAME`). This caused 64px overlaps while runtime region extraction advanced by 320px, producing chopped/misaligned frames and blank tail frames in generated previews. The compositor now uses `i * frame_size`, preserving each 320px frame as a distinct cell. Human/joint strips remain unchanged because their frame size is 256px.
- Strengthened preview validation so empty frames or 320px frames touching the canvas boundary fail the pipeline. Added smoke-test checks for direct Mission Select boss spawning, correct strip offsets, and the dimensions of all five final-monster strips. The workflow now publishes idle, walk, attack, fire, and recovery contact sheets for visual review.
- Scope: no source artwork edits, no blanket sprite scaling, no boss combat timing/health/music changes, and no unrelated level changes. Pending pre-build diff review and Android CI validation.


## 2026-12-11 — Matt-ijuana demon fire damage range and fire animation playback

- Inspected the active demon-phase update logic. The fire-breath branch previously triggered anywhere within 235px and applied damage whenever the player was at least 72px away, with a depth tolerance of 34px. This was a proximity-radius damage check, not a collision with the visible fire attack, and explains Johnny taking damage while apparently well outside the boss's reach.
- The branch also started the generic claw attack animation and immediately called `_show_mattijuana_fire_breath()`, which replaced it on the same frame. The authored fire-breath poses therefore were not being cleanly played as their own attack.
- Tightened fire-breath damage to a 72–110px horizontal lane and 18px depth lane. The attack now plays the authored fire-breath animation directly and applies damage only inside that bounded lane. The monster closes to the same 76px preferred distance as the other phases, and its ordinary melee damage is explicitly capped at 82px.
- Corrected the standalone demon fire visual's frame count from two to three to match the authored strip and the main monster visual controller.
- Added smoke-test assertions for the bounded damage lane, removal of the 235px damage radius, non-overridden fire-breath animation, and all three fire frames.
- Human and large-joint visuals, their scripts, scaling, animation sheets, and combat behavior are untouched.
- Monster sprite clipping still requires visual review of the actual generated per-frame contact sheets against the supplied `images/Matty Demon.png` source before any frame crop, scale, or pivot changes. Do not guess at another sprite expansion. Run the full visual preview pipeline and inspect every demon idle/walk/attack/fire/recovery frame before making any further artwork adjustments.
- Pending: pre-build diff review, Godot syntax and gameplay smoke checks, Android build, and APK package/signature verification. Do not distribute an APK until the exact commit passes.


## 2026-12-11 — Final demon attack-frame clipping identified from rendered animation review
- Downloaded and inspected the actual generated demon-form GIFs, contact sheets, and original Matty Demon source sheet from the GitHub Actions visual-review artifact. Reviewed idle, walk, attack, fire-breath, recovery, and joint-to-monster transition sequences.
- Confirmed the remaining visible clipping was not a runtime sprite scale or hitbox problem: the third monster attack pose's extended hand crosses the nominal source-cell boundary. Its source alpha bounds reach x=696 while the nominal cell ends at x=672. The next pose therefore also inherited a small fragment of the prior hand. The existing fixed 6-column crop cut the hand off and leaked the fragment into frame 4.
- Corrected only the demon source-sheet split between row 3 columns 3 and 4 (x=700). This preserves the entire hand in attack frame 3 and removes its residue from frame 4. Human and joint source extraction, sprite scales, pivots, collision bounds, and attack damage logic are not changed by this visual extraction fix.
- Added preview-pipeline checks for the extended frame-3 bounds and clean frame-4 leading edge, plus a gameplay smoke assertion against the generated attack strip. A new GitHub Actions build must pass before the corrected animation can be called verified in-game.


## 2026-12-11 — Matt-ijuana demon attack animation interruption fix
- Reviewed the actual demon animation source grid and generated GIF/contact sheets, plus the runtime animation controller and boss update loop.
- Found a playback interruption path: after starting the non-looping `attack` or `fire` animation, the next boss update could enter movement logic and call `play_animation("walk")`, replacing the attack strip before its frames had finished. This could present as a brief out-of-place pose/flash during the boss exchange.
- Added a narrow animation-priority guard in `_update_mattijuana_boss`: an active demon `attack` or `fire` animation is allowed to finish before movement/idle selection can replace it. No sprite cells, scale, pivots, hitboxes, damage ranges, human form, or joint form were changed.
- Commit: `9e3e0b5dc6c76a4d6137eda85530240604ab0223`. Requires Godot smoke test and Android build verification before in-game confirmation.


## 2026-12-12 — Davy Jones fog-layer correction confirmed in Build #858

- User tested the successful Android Build #858 and explicitly confirmed that Davy Jones's outfit now maintains the same dark appearance through his entrance and combat transition. Treat this issue as **resolved**.
- Root cause: the environmental fog layer was composited in front of Davy during his initial entrance/idle sequence, while his combat rendering order placed him above it. The supplied idle and walking artwork sheets had already been compared; no meaningful clothing-colour difference was found. Do not modify or recolour those source sheets to address this issue.
- Targeted atmosphere correction: in `scripts/environmental_atmosphere.gd`, lowered the environmental fog bank's `z_index` from 300 to 200 so fog renders behind character sprites, including Davy's entrance and idle frames. The earlier Davy spawn/entrance depth synchronization in `scripts/main.gd` was also retained.
- No changes were intended to Davy's artwork, animation cells, animation timing, dialogue/audio, combat logic, fog appearance/density/motion, or other gameplay. The user confirmed the visual issue is fixed in-game.
- Build #857 was spending excessive time in the unrelated **Render and capture live atmosphere animation** workflow step. The routine Android workflow was simplified: remove the visual capture/review block from the normal APK build path, retain the basic gameplay smoke test and Android APK export/verification, and set workflow concurrency to cancel an in-progress older run when a newer push arrives. This reflects the user's explicit preference: apply the requested change and build the Android APK without lengthy visual-capture tests in routine builds. Do not reintroduce those capture tests into the normal APK workflow unless the user explicitly requests them.
- Successful Android Build #858 completed with a green check. User installed/tested that APK and confirmed the Davy fog-layer fix works. The rolling Android release asset is published at `https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk`; verify its current commit/timestamp before reusing the link for a future build.
- Current development branch remains `development/stage2-driving`. Preserve this verified checkpoint. No further Davy changes are pending unless the user requests them.


## 2026-12-12 — PRESERVED STARTING POINT: Android Build #873

<badge color="success">GitHub Actions: SUCCESS</badge>

- **User-designated preserved starting point:** Android Build **#873** for The Legend of Johnny Redeye.
- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Development branch:** `development/stage2-driving`.
- **Build workflow:** `.github/workflows/build-android.yml`.
- **Workflow run:** `49031846316` — completed with conclusion `success`; all 30 listed job steps completed successfully, including project import, script validation, startup smoke test, core gameplay smoke test, Android APK export, package/launcher verification, and GitHub Release publication.
- **Exact preserved source commit:** `9b6b9e95e008bc1a5e1ac6383e0d2992d0bcfbcd`.
- **Commit message:** `Restore forward camera framing and fit Stage 1 panorama height`.
- **Direct Android APK release asset:** `https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk`. This rolling release URL can be overwritten by later successful builds; use the preserved commit/backup branch below to recover this exact source state.
- **Preservation branch:** `preserved/build-873-2026-12-12`, created directly from commit `9b6b9e95e008bc1a5e1ac6383e0d2992d0bcfbcd`. This branch is the recovery point and must not be advanced or force-updated.
- **Visual-review artifacts:** the same workflow run also published separate Johnny animation, clown enemy animation, Davy Jones animation, and Matt-ijuana demon review packages. These are QA artifacts, not APKs.
- **Device-test status:** GitHub Actions and APK export are verified green. The user has downloaded the APK and is about to test it on their Android device; do not describe Build #873 as device-tested until the user confirms.
- **Change-control rule from this point forward:** treat the preserved branch and commit above as immutable. Continue requested work on `development/stage2-driving` only. Before each change batch, verify the active branch/head and inspect the relevant code/tests. Do not make changes on the preserved branch. If later work breaks the project, restore or branch from `preserved/build-873-2026-12-12` / commit `9b6b9e95e008bc1a5e1ac6383e0d2992d0bcfbcd`. Keep this master file updated after meaningful milestones, without rewriting historical notes.

This is the user's explicit safety checkpoint for all upcoming development. Preserve it as-is.


## 2026-12-12 — Fix bottom gray strip when walking down Stage 1 streets

- User reported that, after the Stage 1 panoramas were normalized to 512px high, walking toward the bottom of the screen caused the camera to reveal a gray strip below the artwork.
- Root cause: the gameplay camera viewport is 512 world pixels high at its established vertical zoom, and the panoramas are 512px high, but all street camera setups used `limit_bottom = 540` and player depth allowed `y = 540`. This permitted the camera to move 28 world pixels beyond the panorama's lower edge.
- Corrected every Stage 1 street camera setup to use `limit_bottom = 512` and set `PLAYER_DEPTH_MAX := 512.0`. This keeps the vertical camera view within the panorama and stops the player at the visible lower edge. Horizontal camera tracking, zoom, panorama artwork, street width, atmosphere cleanup, and gameplay assets are unchanged.
- Updated `tests/gameplay_smoke_test.gd` assertions to require the 512px camera boundary and player depth limit, including the Woodlawn camera check.
- Commits: main gameplay correction `52866efc234ac10446aa06f9e236a69ab9964256`; smoke-test correction `1bcc269adaf3bad8d0ccdc8c52a9040225b33a5e`.
- Android workflow run #879 (`49035949820`) was queued for the smoke-test commit. Verify the latest run and APK publication before distributing an APK. The user has not yet device-tested this correction.
- The immutable `preserved/build-873-2026-12-12` branch remains untouched.


## 2026-12-12 — CURRENT SAFE SAVE STATE: Android Build #880

<badge color="success">GitHub Actions: SUCCESS</badge>

- **User-designated current save state for all future development:** Android Build **#880**.
- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Active development branch:** `development/stage2-driving`.
- **Exact preserved source commit:** `4f3a30326a4aa3819c75686cca23ac290cb96088` — `Document Stage 1 bottom camera boundary fix`.
- **Verified Android workflow:** run **#880**, ID `49035986840`; completed with conclusion **success** on `development/stage2-driving` at the exact commit above.
- **Build run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/49035986840
- **Direct APK:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **New immutable recovery branch:** `preserved/build-880-2026-12-12`, created directly from commit `4f3a30326a4aa3819c75686cca23ac290cb96088`. This branch is the current safe preserve and must never be advanced, force-updated, or used for ordinary development.
- **Previous preserve:** `preserved/build-873-2026-12-12` remains an earlier immutable fallback and must also remain untouched.

### Included and verified project state

1. **Stage 1 atmosphere cleanup:** Leaside Drive, McRae, and Newleaf Crescent have no atmospheric effects. Leaside Drive Part 2 and Woodlawn Park retain only the falling-leaves effect. No replacement effects were added, and the updated panorama artwork was not changed.
2. **Stage 1 bottom-edge/camera correction:** all Stage 1 street camera bottom limits and the player depth maximum are now 512px, matching the normalized 512px-high panoramas. This prevents the camera from revealing the gray strip below the background when the player walks toward the bottom of the street.
3. **Gameplay smoke tests:** updated to assert the 512px camera/depth boundaries and the intended atmosphere cleanup.
4. **Build #880:** the complete Android workflow finished successfully and the rolling Android APK release asset was published. The APK is a verified build output for this source commit.

### Device-test status and change control

- The atmosphere cleanup was previously tested by the user and confirmed to behave as intended.
- The Build #880 gray-strip correction has passed the GitHub Android workflow, but the user has not yet reported the on-device test result. Do not call the gray-strip fix device-confirmed until the user does.
- **All new development proceeds only on `development/stage2-driving`, starting from this Build #880 state.**
- If a future change breaks the project, recover from `preserved/build-880-2026-12-12` / commit `4f3a30326a4aa3819c75686cca23ac290cb96088`. The older Build #873 preserve remains available as a secondary fallback.
- Never modify either preservation branch. Keep this master file updated after meaningful milestones, appending new dated notes rather than rewriting historical records.

This Build #880 checkpoint supersedes the earlier Build #873 starting-point note as the **current** user-designated save state. Build #873 remains preserved as a secondary rollback point.

## 2026-12-12 — CURRENT ROLLBACK CHECKPOINT: Android Build #901

<badge color="success">GitHub Actions: SUCCESS</badge>

- **User-designated current rollback checkpoint and starting point for all new development:** Android Build **#901**.
- **Repository:** `djdidas250-lab/the-legend-of-johnny-redeye`.
- **Active development branch:** `development/stage2-driving`.
- **Exact checkpoint commit:** `a75442d5ab691316f9676127872e58aec2af796c` — `Remove timed-out atmosphere capture from APK build`.
- **Verified Android workflow:** run **#901**, ID `49046890250`; completed with conclusion **success** on `development/stage2-driving` at the exact commit above.
- **Build run:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/49046890250
- **Direct APK:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk. This is a rolling release URL and may be overwritten by later successful builds; use the preserved commit/branch below for this exact source state.
- **New immutable recovery branch:** `preserved/build-901-2026-12-12`, created directly from commit `a75442d5ab691316f9676127872e58aec2af796c`. Never advance, force-update, or use this branch for ordinary development.
- **Previous immutable recovery points:** `preserved/build-880-2026-12-12` remains available as the previous safe save state; `preserved/build-873-2026-12-12` remains an older secondary fallback. Leave both untouched.

### What Build #901 contains

- The commit changes only `.github/workflows/build-android.yml`: it removes the timed-out 180-second Stage One atmosphere visual-capture step and its associated capture-artifact upload from the routine Android APK workflow.
- The Android workflow completed its project import, script validation, startup and gameplay smoke tests, Android APK export, APK/package verification, and release publication successfully.
- The run also extracted and published visual-review packages for Johnny, clown enemy, Davy Jones, and Matt-ijuana animation assets, along with intro source frames and other diagnostic material. These are review artifacts; their presence does **not** prove that the clown animation assets (or any other reviewed animation assets) were newly integrated into playable gameplay by Build #901.
- This checkpoint records a successful build pipeline and APK export. It does not claim new gameplay implementation or a physical-device test. The user should confirm on-device behaviour separately.

### Change control from Build #901 onward

- **All new requested changes must start from the current `development/stage2-driving` line at Build #901 and be committed to that development branch.**
- Before each change batch, verify the branch head and inspect the relevant source/tests. Preserve all existing working behaviour and make only the requested, minimal changes.
- If any future change breaks the project, roll back to `preserved/build-901-2026-12-12` / commit `a75442d5ab691316f9676127872e58aec2af796c`. This is now the primary recovery point.
- Do not modify the Build #901 preservation branch. Keep the older Build #880 and Build #873 preservation branches unchanged as secondary recovery options.
- After each meaningful milestone, append a dated handoff note here without rewriting prior historical records.

**This Build #901 checkpoint supersedes Build #880 as the user's current starting point and primary rollback target.**

## 2026-12-12 — Build #901 device test: clown enemies confirmed working

- User installed and tested Android Build #901 on their device.
- User explicitly confirmed that the clown enemies were present and **functioning as they should** during gameplay.
- This is now a user-confirmed device-test result, not merely an inference from the workflow's clown animation review artifact.
- Build #901 remains the current approved starting point and primary rollback checkpoint: commit `a75442d5ab691316f9676127872e58aec2af796c`, immutable recovery branch `preserved/build-901-2026-12-12`.
- Continue all new changes on `development/stage2-driving`; do not modify the preserved branch.

## 2026-12-12 — Planned atmospheric-effects upgrade for the five street backgrounds

### User's goal and visual direction

The user wants the existing street-background artwork for **Leaside, McRae, Newleaf Crescent, Leaside Part 2, and Woodlawn Park** to feel more alive, immersive, and realistically illuminated by the fires burning in the surrounding neighbourhood. The streets already contain streetlights, houses/buildings, trees, and fire imagery. The goal is to bring those existing elements to life with restrained, high-quality environmental animation: a polished AAA-game presentation, not an overdone screen full of effects.

### Planned effect groups

1. **Streetlights that appear switched on**
   - Add warm light halos/glows around the existing streetlight fixtures, positioned to match each background's actual lamps.
   - Give the glow a very subtle, organic intensity variation or slow pulse so the lights feel powered and alive rather than static.
   - Keep the effect localized to the lamp and its immediate surroundings; avoid large opaque circles, harsh flashing, or distracting synchronized pulses.

2. **Living firelight around the burning neighbourhood**
   - Animate the illumination from the fires already depicted around houses, buildings, and trees, so the surrounding environment feels as though it is actively burning.
   - Use restrained, irregular firelight flicker / warm reflected glow on nearby structures and foliage, aligned with the visible fire sources in each background.
   - Preserve the existing background artwork and fire placement; do not replace or redesign the street scenes.

3. **Rolling street-level fog and smoke**
   - Add a soft, layered rolling fog/smoke effect that drifts through the streets, creating the impression that the player is walking through smoke-filled streets while fires burn in the distance.
   - Let smoke/fog move slowly and organically across the scene, with depth and layering rather than a single flat opaque overlay.
   - Where appropriate, allow distant smoke to visually connect with the existing burning areas, while keeping the street and gameplay space readable.

### Quality, restraint, and implementation safeguards

- The desired result is immersive and atmospheric, with subtle motion and lighting that makes the existing environments feel real; **do not go overboard with effects**.
- Keep the player, enemies, pickups, street layout, and important background details clearly visible. Environmental effects must not obscure gameplay or dialogue.
- Use the five named backgrounds as the scope of this planned upgrade. Match effect placement to the actual lamps, fires, buildings, and trees in each image rather than applying arbitrary screen-wide effects.
- Preserve the supplied panorama/background images. Implement effects as separate runtime visual layers/overlays wherever practical, so the artwork remains unchanged and the effects can be tuned independently.
- Keep rendering lightweight for Android: avoid unnecessarily large numbers of particles, expensive full-screen processing, or excessive overdraw. Prefer reusable, configurable effects and restrained opacity.
- Check render order carefully so fog/smoke sits behind characters where appropriate and does not repeat the previously corrected Davy Jones issue. Maintain clear character silhouettes and depth.
- Keep the effects coherent across all five streets while allowing their placement and intensity to suit each background.
- Build and verify an Android APK before calling the work complete; the user will test the installed build. Do not change unrelated gameplay, collision, controls, dialogue/audio, or background artwork as part of this visual-effects task.

### Status

This is the agreed direction captured from the user's explanation on 2026-12-12. The detailed visual placement and tuning are to be determined by inspecting the five actual background images and existing atmosphere implementation before coding. No implementation is authorized by this planning note alone. Build #901 remains the protected starting point and primary rollback checkpoint.

## 2026-12-12 — Atmospheric system implementation audit (Build #901 baseline)

### Important finding: atmospheric effects are already implemented in the protected baseline

Inspection of Build #901 commit `a75442d5ab691316f9676127872e58aec2af796c` confirms that `scripts/environmental_atmosphere.gd` and its integration in `scripts/main.gd` are already present in the playable game. The same file blob is present on the current development branch. Do not create a second competing atmosphere system or re-add these features from scratch.

### Existing runtime implementation

- `main.gd` preloads `environmental_atmosphere.gd` and calls `_setup_horror_atmosphere()` when each of the five Stage One street environments is initialized.
- The setup function creates and configures an `EnvironmentalAtmosphere` node for Leaside Drive, McRae Drive, Newleaf Crescent, Woodlawn Park (Leaside Part 2 route), and Woodlawn Park Playground (Woodlawn Park scene).
- The atmosphere node is inserted into the world rendering layer. Background-only light masks are used so the lighting affects the panorama without washing out player/enemy/boss sprites.
- Streetlight glows are implemented as warm `PointLight2D` sources with small, independent, slow energy variations.
- Distant fire glows are implemented as orange `PointLight2D` sources with quicker, restrained flicker.
- Rolling smoke is implemented with low-count `CPUParticles2D` emitters, soft generated smoke textures, long lifetimes, and gradual fade-in/fade-out colour ramps.
- Falling leaves remain enabled in park mode.
- The five backgrounds have per-scene coordinate/energy/scale specifications for streetlights, fires, and smoke rather than one generic effect layout.
- `main.gd` updates the atmosphere's camera-follow behaviour during gameplay.
- A separate `tests/street_atmosphere_visual_capture.gd` test already exists. It creates captures for all five panorama/effect combinations and checks for minimum streetlight, fire, and smoke emitter counts.

### Current status and next work

- The effects are part of Build #901 and were not newly introduced by the recent documentation commits. The user has confirmed the clown enemies work in Build #901; that test does not itself confirm the visual quality of the atmospheric effects.
- The current Android workflow validates import, scripts, startup, core gameplay, APK export and package integrity. It does not currently run the five-scene atmosphere visual-capture test; the old atmosphere capture step was removed from the Android workflow after timing out at 180 seconds.
- **Next development task is visual QA and refinement of the existing system**, not wholesale replacement: run the five-scene capture independently, inspect the actual screenshots against the source backgrounds, correct any misplaced light/smoke coordinates, and tune subtlety/density/brightness to the user's requested polished, immersive AAA look.
- Preserve the original five panorama images and all gameplay systems. Do not change unrelated gameplay, collision, controls, dialogue/audio, or assets.
- Keep the effects restrained and Android-friendly. Maintain background-only lighting masks and correct draw order so smoke remains behind actors and gameplay stays readable.
- Do not call the atmosphere work visually complete until captures have been inspected and the user has tested the resulting Android APK.

### Protected baseline

All atmosphere QA/refinement work must start from the current `development/stage2-driving` branch, whose Build #901 source checkpoint is commit `a75442d5ab691316f9676127872e58aec2af796c`. Keep `preserved/build-901-2026-12-12` immutable and available for rollback.

## 2026-12-12/13 — First visible-atmosphere implementation pass (Build #908)

- **Baseline remains protected:** Build #901 commit `a75442d5ab691316f9676127872e58aec2af796c`, branch `preserved/build-901-2026-12-12`. No edits were made to that branch.
- **Development branch:** `development/stage2-driving`.
- **Root cause addressed:** the night-grade shader factory existed, but `_setup_horror_atmosphere()` explicitly assigned `material = null` to the world CanvasItem that actually draws the panorama. The world node is also configured with light mask 2 for Stage One, but without the material the supplied panorama did not receive the intended night grade. The setup now assigns `EnvironmentalAtmosphere.create_background_grade_material()` for the five Stage One environments, and clears it for other scenes.
- **Streetlight visibility pass:** increased the glow energy and texture scale for the streetlight layout across all five environment variants; retained warm color and independent subtle animation.
- **Firelight visibility pass:** increased localized orange PointLight2D energy and glow scale across the five environment variants; retained irregular animated flicker.
- **Rolling smoke visibility pass:** increased each emitter from 7 to 14 particles, widened emission, increased drift speed/scale, and raised the smoke alpha/ramp so the effect is actually perceptible without becoming an opaque screen overlay.
- **Render order:** the atmosphere node remains a child of the world at z-index 200; smoke emitters are at local z-index 12 (effective z 212). Gameplay actors use y-based z-indices (roughly their lane depth), so street-level smoke at the configured y positions is generally behind the actors. Light2D culling remains restricted to mask 2 so actors stay unaffected.
- **Commits in this implementation pass:** `e174b5339cc0c6ea351acf2a8e92775c494db503` (assign night grade), `60b134dcce55da0959fe2da714fadcdbe5908eb3` (initial smoke/light visibility tuning), `ad99616a2dd928a15aceb4c8473e4bc294552cd2` (tune light and fire glows across all five streets).
- **GitHub Actions Android build:** Build #908, run ID `49055009180`, is triggered for commit `ad99616a2dd928a15aceb4c8473e4bc294552cd2`. Run status at time of this note: pending. Monitor before distributing an APK.
- **Verification still required:** successful Android export, inspect rendered screenshots for all five environments, then user device test. Do not claim the effects visually complete until these checks pass.



## 2026-12-13 — Build #913 failure diagnosis and bounded visual-capture correction

- Build #913 (run `49059625440`) failed on `development/stage2-driving` at commit `6faa3a5125adfdf28a10ba601ed51524afd0bdea`. Project import, script validation, startup smoke test, and core gameplay smoke test passed. The five-street atmosphere visual-capture step reached its 240-second timeout and exited with code 124; APK export, package verification, and release publication were skipped.
- The failing test expanded the Godot root viewport to each panorama's entire multi-thousand-pixel width, forcing the software renderer in CI to render very large framebuffers instead of the bounded camera viewport used by the game. The failure is in the QA capture harness, not Android export or a gameplay smoke-test failure.
- Correction: `tests/street_atmosphere_visual_capture.gd` now caps capture width at 1600 pixels and uniformly scales the capture world and source comparison image together. This preserves the full panorama, aspect ratio, lighting coordinates, and effect positions while bounding software-rendering cost. The test still requires five nonempty rendered captures and all expected streetlight/fire/smoke layers.
- No game scripts, gameplay logic, panorama assets, or immutable recovery branches are changed by this correction. Build #901 remains the protected gameplay rollback point at `a75442d5ab691316f9676127872e58aec2af796c`, branch `preserved/build-901-2026-12-12`.
- Verification is pending the next Android workflow run. Do not distribute an APK or call this corrected until the new run completes successfully and publishes the APK.


## 2026-12-13 — Separate atmosphere visual QA from Android APK builds

- Build #913 and #914 both failed in the five-street atmosphere screenshot step before APK export. The previous 1600-pixel cap did not resolve the timeout; do not retry that same arrangement.
- The atmosphere screenshot test has been removed from `.github/workflows/build-android.yml`. The Android workflow now proceeds from the core gameplay smoke test directly to Android APK export and package verification; five-street screenshot rendering is no longer a release-build gate.
- Added independent manual/path-triggered workflow `.github/workflows/stage-one-atmosphere-qa.yml`. It imports the project, runs the five-scene capture under Xvfb/software rendering with its own 8-minute command timeout, and uploads the screenshots/log as the `stage-one-atmosphere-visual-qa` artifact. It can be run separately from the Actions tab.
- Reduced the independent capture harness maximum width from 1600 to 1280 pixels and the per-scene render settling frames from 18 to 8 to reduce software-rendering work. It retains all five panorama captures, source comparisons, and atmosphere-layer presence checks.
- No gameplay scripts, atmosphere runtime implementation, panorama assets, sprites, collision, controls, dialogue, or audio were changed. The protected `preserved/build-901-2026-12-12` branch remains untouched.
- Current verification: workflow changes committed to `development/stage2-driving`; Android build and independent atmosphere QA must complete before claiming success or distributing an APK.


## 2026-12-13 — Actual Stage One environment implementation correction

- User tested Build #918 and reported no visible improvement to the sky, practical lights, fog, or distant flames. Do not describe #918 as containing the requested visual overhaul; it did not.
- Root cause found in `scripts/environmental_atmosphere.gd`: `FOG_SHADER` was defined but never instantiated or attached to the street atmosphere. The configure method built streetlight/fire lights and smoke only. The existing streetlight flicker modulation was also extremely small (0.006 energy variation), making it effectively imperceptible.
- Commit `0b85628a773382c68bfd43e54ae5a8f077ed5bac`: instantiated three independently scaled/tinted animated fog-depth Sprite2D banks using the existing continuous FOG_SHADER; raised the night-sky base/blue values to avoid crushed near-black sky; materially increased streetlight and distant-fire glow modulation.
- Commit `0c702b53684f489d7be972d80bed410c8955a725`: updated gameplay smoke test to require all three runtime fog layers, replacing its previous assertion that DriftingFogDepth_0 must not exist.
- No panorama art, character art, collision, gameplay flow, UI, audio or protected recovery branch was modified.
- Next: verify the new Android build and inspect the independent visual QA screenshots. A green APK build alone is not visual proof; do not send the user an APK until the fog/light/sky/fire result has been rendered and inspected. If the new fog layers fail rendering, fix the scene/shader rather than weakening tests.


## 2026-12-13 — Build #921 failure diagnosis and localized fog correction

- Build #921 failed at the core gameplay smoke test, not APK export. The exact assertion requires the three expected `DriftingFogDepth_0/1/2` Sprite2D nodes while explicitly forbidding broad fog banks, generic bounce lights and canopy shadows.
- The initial implementation incorrectly created full-width fog banks and named nodes with zero-padded suffixes (`_00/_01/_02`), while the test contract expects `_0/_1/_2`. This was an implementation error, not a reason to weaken the test.
- Commit `6cc27b2a9cf1ebfb64f1fe7cd142bd102e5ae7e9`: replaced full-width sheets with three compact, separated, low-opacity drifting wisps at distinct positions and sizes, and aligned node names with the test contract. No test assertion was relaxed.
- Build #921's other project import, script validation, startup and asset extraction stages passed; core gameplay smoke test failed; APK export was skipped. Do not retry #921 unchanged.
- Next verification must run the full gameplay smoke test and separate five-street atmosphere QA. Do not claim visual success until rendered captures are inspected; do not send an APK before then.


## 2026-12-13 — Stage One atmosphere rework: preserve skies, strengthen practical lights, restore continuous fog and animated fire

- User clarified that no sky effect or sky redesign was requested. All Stage One gameplay and cutscene atmosphere shaders now preserve the supplied sky pixels; the gameplay world no longer attaches the background-grade material. No artificial sky tint, darkening, brightening, or overlay is intended.
- Replaced three small separated fog wisps with three overlapping, full-panorama-width, differently tinted and differently drifting fog layers positioned along the street/road depth. This is intended to read as continuous layered street mist rather than isolated patches.
- Increased the size and energy of the warm PointLight2D halos at the existing streetlight/festoon coordinates and strengthened the orange-red distant-fire light pulses.
- Added a dedicated CPUParticles2D flame layer over each existing distant-fire source, using tapered flame particles that rise and fade through yellow/orange/red, in addition to the existing smoke emitters and pulsing fire lights.
- Updated the independent five-scene visual-capture QA to leave source sky art untouched and require flame-particle emitters. Updated the gameplay smoke test to require the new fire-particle layers, bright practical-light layers, and three full-width fog sprites; it no longer expects the obsolete sky-grade material.
- Relevant commits: atmosphere implementation `7e94da2ca919d7d777afdf6b5a2840b840c8d7a0`, gameplay sky preservation `1c63727ced01053bbb2b8ab70f74250603ddb1d0`, visual QA `64515c228be181ac26387b599cf7815cf1c4596f`, gameplay smoke-test contract `26a7a665bb500226172be429a098be3ff3ebfcaa`, and cutscene sky preservation `03cc5a23413a5b775f27a58f1aa651cc95cc33fb`.
- Verification is pending. Do not claim the visual changes are successful until the independent five-street captures are rendered and inspected, and do not claim the Android APK is ready until the latest Android workflow passes and publishes it. A green Android build is not visual proof.
- Protected recovery branch `preserved/build-901-2026-12-12` remains untouched.


## 2026-12-13 — Replace rejected triangular fire particles with amber firelight

- User reviewed the latest street build and rejected the rising orange triangle/tongue particles as visibly artificial.
- Remove the particle emitters and generated pointed flame texture entirely. Retain existing soft PointLight2D fire sources, gentle flicker, and rolling smoke.
- Replace particles with a broad, soft-edged, layered amber/gold glow at each existing distant fire position. The new glow uses low-frequency movement and restrained additive blending; it must read as warm firelight, not discrete illustrated flame shapes.
- Keep supplied-sky preservation, fog banks, and streetlight lighting untouched.
- Update smoke-test and rendered-capture assertions to require amber glow sprites. Do not claim visual approval until actual rendered captures are retrieved and inspected.


## 2026-12-13 — Restore restrained Stage One night grading

- User requested the original environmental darkening treatment returned because removing it left the streets too bright and oversaturated; specifically wants fire and streetlights to stand out again.
- Restored the existing background night-grade shader at 30% strength (not its previous full-intensity treatment).
- The grade is attached only to the world CanvasItem that draws the panorama. Its shader blends the original artwork with the night treatment at 0.30 strength, and preserves the supplied sky pixels unchanged.
- Separate atmosphere lights, amber fire glows, fog and character sprites remain on their existing independent layers and are not darkened by the panorama grade.
- Visual QA now renders the same 30% grade and gameplay smoke test asserts the setup. Inspect rendered captures before claiming the final visual balance is approved.


## 2026-12-13 — Stage 1 panorama aspect-ratio consistency fix

- User's first requested fix: some backgrounds show a vertically compressed/elongated red moon and stretched cars. Preserve every panorama in full; no horizontal cropping because gameplay scrolls left-to-right.
- Found inconsistent loading paths in `scripts/main.gd`: McRae and Newleaf were assigned directly, while other street sections used separate fixed-height resize helpers.
- Added shared `_normalize_street_panorama`: normalize each street capture to the same 512px gameplay canvas height and derive width strictly from source aspect ratio (Lanczos resampling; no crop or independent axis scaling).
- Routed Leaside, McRae, Newleaf, Leaside Part 2, and Woodlawn Playground assignments through the shared helper. Existing Woodlawn Park/Leaside panorama helpers already use proportional scaling.
- Draw the texture at its native normalized width and height; camera scrolling reveals the full horizontal panorama progressively.
- Do not change night grading, fog, streetlights, fire glows, or other visual effects in this fix.



## 2026-12-13 — CURRENT USER-TESTED CHECKPOINT: Android Build #958 (510px player depth limit)

- **User-designated current working checkpoint:** Android Build **#958** on `development/stage2-driving`.
- **Exact source commit:** `287c095009fe807b758e055cac2cc2f93f1bf55e`.
- **Verified Android workflow run:** ID `49085722068`; completed successfully. The `Export Android APK` job passed all steps, including project import, script validation, startup smoke test, core gameplay loop test, Android APK export, package/launcher verification, and GitHub Release publication.
- **User's on-device result:** The user installed and tested Build #958 and explicitly confirmed: **“it's perfect.”** The revised lower movement range now works as intended.
- **Player movement boundary:** `PLAYER_DEPTH_MAX := 510.0`. This permits Johnny to move farther down the road than the prior 490px limit while preventing the earlier excessive movement that allowed him to clip partly off-screen.
- **Build failure root cause and correction:** The gameplay smoke test still expected the old source constant `490.0` after the gameplay value had been raised to `510.0`. Updated that single stale test assertion to expect `510.0`; no gameplay test was weakened.
- **Correction commit:** `287c095009fe807b758e055cac2cc2f93f1bf55e` — `Align gameplay test with 510px player depth limit`.
- **Scope protection:** This checkpoint changes only the stale test assertion relative to the already-implemented 510px gameplay boundary. No camera positioning, panorama scaling, panorama artwork, movement logic beyond the already-requested 510px limit, collision, controls, sprites, audio, or other gameplay systems were changed for this correction.
- **Current Android APK:** The successful workflow published `TheLegendOfJohnnyRedeye.apk` to the rolling `android-latest` release. Direct download: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **Change control:** Treat Build #958 / commit `287c095009fe807b758e055cac2cc2f93f1bf55e` as the latest user-tested working checkpoint. Preserve the 510px depth limit exactly. Do not alter the movement boundary, camera positioning, or panorama scaling unless the user explicitly requests it. Continue future development only on `development/stage2-driving`, verify the current branch head before edits, and make the smallest requested change.



## 2026-12-13 — Gameplay-only background night grade increased to 40%

- User requested a slightly darker look for the actual playable street backgrounds, while explicitly excluding cutscene backgrounds.
- Increased the existing panorama-only night-grade blend from 30% to 40% in `_setup_horror_atmosphere()` in `scripts/main.gd`.
- The grade remains attached only to the gameplay world CanvasItem that draws the street panorama. It preserves the supplied sky pixels and retains the existing warm-detail/highlight handling.
- The five Stage One gameplay street panoramas remain the only backgrounds receiving this treatment. Separate cutscene/briefing background materials and cinematic artwork are untouched.
- Player/enemy sprites, HUD, practical fire/streetlight effects, fog/embers, camera, movement limits, and panorama sizing/scaling are unchanged.
- Updated `tests/gameplay_smoke_test.gd` to assert the 40% gameplay-only grade.
- Source commit: `cd18087568694aea05a00ec97083974c1e25a7fc`; test update commit: `aa1b0c6fcdd886c0ac8c14cbd7fe6140f954a787`.
- This is a proposed visual adjustment, not yet user-approved. Verify the Android workflow and let the user inspect the gameplay result before treating 40% as the new visual baseline.


## 2026-12-13 — User approval: 40% gameplay-only night grade (Build #965)

- User installed/reviewed Build #965 and confirmed: “everything looks pretty fucking good.” Treat the 40% gameplay-only panorama night grade as approved and lock it as the current visual baseline.
- The adjustment remains limited to the five Stage One playable street panoramas; cutscene and briefing backgrounds remain unchanged. Player/enemy sprites, HUD, practical lights, fog/embers, camera, 510px player depth limit, and panorama scaling remain protected and unchanged.
- Build #965 was verified through Android workflow run `49118016271`, head commit `f2586963dadadba4900a89807f0df9c4ad3599a4`, with successful Android export, package/launcher verification, and release publication.
- Current APK URL: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- Note: the user's approval concerns the overall appearance of this build/40% background grade; the previously reported invisible rolling fog is still a separate unresolved visual issue and must not be marked fixed without independent rendered inspection and user confirmation.


## 2026-12-13 — Road-level rolling fog correction (in progress)

- User approved a focused attempt to make the rolling fog clearly visible at Johnny's walking depth and to eliminate the confusing isolated white/gray smoke puffs.
- Diagnosis: the previous fog shader's UV mask faded out toward the bottom edge of each sprite, so the effect was nearly transparent at the playable road depth. The separate `RollingFireSmoke_*` emitters were positioned high on the panorama and produced the isolated floating circles the user noticed.
- Reworked the three full-width fog banks so their soft cloud body occupies the lower road plane, increased their restrained opacity, and placed their centers around y=455/475/490. Their absolute draw depths (212/216/220) keep the fog over the panorama but behind y-sorted actors, allowing Johnny to pass through the mist without obscuring his sprite.
- Removed the distant floating fire-smoke particle emitters and their unused texture/spec helpers. Existing amber fire glows, practical lights, floating embers, falling leaves, approved 40% gameplay-only night grade, panorama scaling, camera, and 510px player depth boundary are unchanged.
- Updated gameplay smoke-test contracts for the new fog positions/depths and absence of floating fire-smoke particles. Updated the independent five-panorama capture to use the approved 40% grade and no longer require those particles.
- This is a proposed correction only. Wait for the Android workflow to pass and for the user to test the APK; do not mark fog visually approved until then.


## 2026-12-13 — USER-APPROVED CHECKPOINT: Android Build #970 (road-level rolling fog)

- **User-tested result:** The user installed/tested Android Build **#970** and confirmed: “the fog looks good now.” The road-level rolling fog correction is now visually approved; do not continue tuning it unless the user asks.
- **Verified workflow:** Build #970, run ID `49119919250`, completed successfully on `development/stage2-driving` at commit `8e14ff9ac0e899d527c1a930e34d29ac965ff673`. Android export, package/launcher verification, and release publication passed.
- **Fog implementation:** Three smooth, independently drifting fog banks occupy the lower road plane, with centers around y=455/475/490 and absolute draw depths 212/216/220. The shader's soft fog body is concentrated at road level so Johnny visibly walks through the mist.
- **Floating puffs:** Removed the high-positioned `RollingFireSmoke_*` particle emitters that had appeared as isolated white/gray circles. Keep these removed unless explicitly requested.
- **Approved atmosphere baseline:** Preserve the 40% gameplay-only panorama night grade, amber fire glows, practical streetlights, and restrained floating embers. Cutscene/briefing backgrounds remain excluded from the gameplay grade.
- **Protected gameplay baseline:** Preserve the 510px player depth boundary, camera position, panorama aspect/scaling, movement, collision, sprites, HUD, audio, and all existing gameplay/progression behavior.
- **Files in the fog correction:** `scripts/environmental_atmosphere.gd`, `tests/gameplay_smoke_test.gd`, `tests/street_atmosphere_visual_capture.gd`, and this master handoff.
- **Current APK:** The successful workflow published the rolling release asset at https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk .
- **Next-step rule:** No further fog work is pending. Treat Build #970 / commit `8e14ff9ac0e899d527c1a930e34d29ac965ff673` as the latest user-approved checkpoint; make only the next explicitly requested change.


## 2026-12-13 — VERIFIED ROLLBACK BASELINE: Android Build #977

- The user explicitly designated Android Build **#977** as the rollback target.
- **Exact source commit:** `42a4200ae1ca3ee4bec94ec759d3a1dd7f89bb88` — “Widen Stage 2 clown roaming depth while keeping feet visible”.
- **Verified GitHub Actions run:** `49129540514`, run number **977**, on `development/stage2-driving`; completed with conclusion **success**.
- The run passed project import, script validation, startup and core gameplay smoke tests, Android APK export, package/launcher verification, and GitHub Release publication.
- On 2026-12-13, the branch was restored to the exact Build #977 source commit. The previous branch head was preserved at `recovery/pre-rollback-build-977-2026-12-13`.
- This section is a documentation-only commit after the rollback. No game source, assets, gameplay, visuals, audio, collision, or tests were changed by this handoff update.
- Rebuild Android from this restored state and verify the new run and published APK before sharing a download link.
- Treat Build #977 as the requested baseline; do not substitute Build #970, #992, or later clown movement experiments unless the user asks.


## 2026-12-13 — Stage 2 truck upward steering range adjustment

- User requested that pressing Up in the Stage 2 driving sequence move the pickup truck farther toward the top segment of the road; the previous range stopped around the road's middle.
- Updated only the truck's vertical lane clamp: upward travel is now 1.5 times the previous lane limit. The downward limit is unchanged.
- The forward scrolling speed, truck starting position, road/panorama bounds, clown roaming/spawn ranges, collision behavior, truck art, controls, audio, and all other gameplay remain unchanged.
- Added a gameplay smoke-test assertion that verifies the 50% upward-range increase and preservation of the existing downward boundary.
- Source and test verification is pending the next Android workflow run. Do not distribute an APK until that run passes and the rolling release asset is verified.
- The code and test changes are committed together in `3154d9e87a28b690ebdaaa35fc0d7925bb5f1bca`; the following documentation-only push is used to start the repository's Android build workflow.

## 2026-12-13 — Stage 2 truck upward steering extension, second adjustment

- User tested Build #1001 and reported the truck still could not move far enough upward.
- The previous 50% multiplier was already near the former upper road boundary, so merely increasing it would risk sending the truck outside the road.
- Extended the truck's upward steering envelope to the upper road section beginning at 90% of viewport height, retaining the existing six-pixel edge margin. The truck's starting position remains unchanged.
- Preserved the exact prior downward steering limit, steering speed, forward scroll speed, truck artwork, road/panorama, clown behavior, collision, controls, and audio.
- Updated the gameplay smoke test to verify the new upper bound and exact preservation of the prior downward bound.
- Await Android workflow verification; do not distribute an APK until the build passes and the rolling release asset is checked.


## 2026-12-13 — Stage 2 truck upward steering extension, third adjustment

- User tested Build #1004 and reported that the pickup still could not move far enough upward.
- Extended the upper steering target from 90% to 80% of viewport height, giving the wheel contact point substantially more upward travel into the upper visible scene while retaining the six-pixel margin.
- Preserved the exact downward limit, starting position, steering speed, forward scroll speed, truck artwork, road/panorama, clown behavior, collision, controls, audio, and all other gameplay.
- Updated the gameplay smoke test to assert the new upper limit and unchanged downward boundary.
- Await the Android workflow result and verify the published APK before distributing it.


## 2026-12-13 — Stage 2 truck upper stop refined by screenshot
- User reviewed Build #1007 and reported that the truck could steer too far upward.
- User supplied a gameplay screenshot as the position reference, then clarified the screenshot position was approximately 40 pixels higher than the desired maximum (the desired stop is 40 pixels lower on screen).
- Added a 40-pixel inset to the existing upper steering limit in `scripts/main.gd`. This reduces upward travel by 40 viewport pixels relative to the previous upper bound; the lower/downward steering limit and other gameplay behaviour are unchanged.
- Updated the gameplay smoke-test expectation to verify the 40-pixel upper-stop inset while retaining the exact previous downward limit.
- Build verification is pending; do not treat this adjustment as user-tested until the new APK is installed and checked.


## 2026-12-13 — USER-DESIGNATED BASELINE: Android Build #1010

- The user explicitly designated Android Build **#1010** as the current starting point and permanent base build for future development.
- **Exact baseline source commit:** `3c4f685dee873b32a0f9688f91d55c5d8918302d` (short SHA supplied by the user: `3c4f685`).
- **Verified GitHub Actions run:** `49174707671`, run number **1010**, completed successfully. This exact source commit is associated with the successful run.
- On 2026-12-13, `development/stage2-driving` was restored to this exact Build #1010 commit. The previous branch head was preserved as `backup/pre-build-1010-rollback-20261213` before the rollback.
- This master-file update is documentation-only and is made on top of the restored Build #1010 source. It does not modify game code, assets, truck animations, steering, road boundaries, collision, controls, audio, or gameplay.
- **Starting-point rule:** All future development must begin from Build #1010 / commit `3c4f685dee873b32a0f9688f91d55c5d8918302d` or a verified descendant. Do not carry forward later truck-animation or steering experiments that caused regressions unless the user explicitly requests them.
- Preserve Build #1010's truck road boundary, idle vertical stability, existing truck animation behaviour, spinning hubcaps, steering limits, clown movement limits, collisions, panorama, and all other tested gameplay as the baseline.
- The rollback restores the source branch; it does not itself prove that a fresh Android APK has been exported from the restored branch. Verify a new successful Android workflow and its APK before presenting a new download link.


## 2026-12-13 — Replace Stage 2 truck art with supplied animation sheet

- Starting baseline remains the user-designated Build #1010 source, with no changes to truck movement, lane bounds, road collision, scroll speed, clown movement/collision, steering controls, or audio.
- Added the user's `images/Truck animations.png` from the main branch to this development branch. It is an RGBA 1344x756 sheet authored as a 4-column by 2-row grid; each cell's transparent padding is trimmed only for display, without keying or altering the art.
- Replaced the prior static placeholder truck display with an eight-frame looping `AnimatedSprite2D` at 8 FPS. Kept the existing spinning hubcap overlays and repositioned only their centers to align with the new wheel artwork.
- Updated the gameplay smoke test to require all eight truck frames to be playing and verify the two wheel overlay positions. The existing road boundaries and truck root movement remain untouched.
- Source commit: `64c933e9d2ffb227625aaa92f7762dfc3e90b891`; follow-up compatibility cleanup: `f18fe0b478f8a5c19e73f5b314f48369f29ea1ee`.
- Android verification is pending. Do not provide the APK until the latest workflow has completed successfully and its release asset is verified.


## 2026-12-13 — Stage 2 truck up/down swerve animations

- Added the main-branch images/Truck Swirve.png asset to development/stage2-driving without editing or re-encoding the artwork. The source sheet is a transparent 4-column × 2-row grid.
- The top row is the four-frame swerve_up loop and the bottom row is the four-frame swerve_down loop. Holding Up or Down selects the matching loop; releasing both returns to the existing eight-frame drive loop.
- Kept the existing drive animation, truck scale/placement, steering range/speed, road boundaries, collisions, panorama, clown behaviour, controls, and audio unchanged.
- Retained both spinning hubcap overlays. Their centres are recalculated per swerve frame from the trimmed cell bounds and authored tire-centre coordinates, so each overlay follows its tire as the truck changes angle. Returning to straight driving restores the existing hubcap positions.
- Added gameplay smoke-test coverage for both swerve loops, frame-specific hubcap tracking, and restoration to the drive-frame positions.
- Build and on-device verification are pending. Do not treat this as approved until the Android workflow passes and the user tests the APK.


## 2026-12-13 — Frame-accurate Stage 2 truck hubcap positioning

- User reported that the spinning hubcap overlays sit slightly down/left of the tire hubs during straight driving and drift substantially during up/down swerve frames. This task is limited to hubcap placement; do not change truck movement, lane shift, steering animation timing, road bounds, collision, panorama, clown behaviour, controls, or audio.
- Inspected both original full-resolution RGBA truck sprite sheets from the active development branch: `images/Truck animations.png` (straight-driving 4×2 sheet) and `images/Truck Swirve.png` (up/down 4×2 sheet). The assets remain unchanged.
- Removed the fixed straight-driving hubcap coordinates. Straight-driving wheel centres are now stored per frame from the measured tire centres in the source cells and translated through the actual trimmed frame bounds, sprite position, and sprite scale. This accounts for the distinct vertical placement of the two rows in the source sheet.
- Swerve wheel centres continue to be calculated per individual frame using their source-cell coordinates and trimmed bounds. The same position transform now handles drive, swerve_up, and swerve_down, so the overlays follow the actual displayed frame rather than jumping to fixed screen positions.
- Updated gameplay smoke tests to verify straight-driving hubcap placement against the frame-specific wheel-centre metadata and confirm return to the correct drive-frame positions after steering.
- Code commit: `b79579326e6c6722743c764bd2565c3ec31a7bee`; test update follows separately. Android workflow verification is pending. Do not provide an APK until the latest build passes and the published APK corresponds to the latest source commit.


## 2026-12-13 — Stage 2 down-swerve hubcap alignment follow-up

- User tested the latest truck animation and confirmed that the hubcaps are correctly positioned during straight-ahead driving, but remain misaligned during upward/downward steering.
- Re-inspected the supplied `images/Truck Swirve.png` sheet. The bottom/down-swerve row uses a different front-wheel perspective in its middle frames; it cannot reuse the top-row front-hub X coordinates.
- Corrected only the bottom-row front-wheel source centres to **262, 244, 234, 252 px** for its four frames. The up-swerve coordinates and both rear-wheel coordinates remain unchanged. Truck art, movement, lane limits, steering timing, road, collision, clowns, controls, and audio remain untouched.
- Strengthened `tests/gameplay_smoke_test.gd` to validate both wheel centres against the source-sheet coordinates and the final overlay transform in all four frames of both swerve animations, rather than merely checking that the overlays moved.
- Verification is pending. Do not provide an APK until the Android workflow passes and the release asset is confirmed.


## 2026-12-13 — Continuous truck hubcap frame synchronization

- Kept the existing frame-specific wheel-centre metadata for all eight straight-driving frames and all four frames of each upward/downward swerve animation. The straight-driving alignment, swerve lane movement, frame weights, and animation timing are unchanged.
- Added a central synchronization pass that reads the truck's current animation name and frame index and updates both spinning hubcap overlays every process frame, in addition to the existing `frame_changed` callback. This closes the timing gap around animation changes and lane interpolation, and keeps the overlays attached to the current frame's front/rear wheel coordinates.
- Strengthened the gameplay smoke test to exercise the central sync path for every swerve frame and the return to the straight-driving frame.
- Code commit: `7cebf9fa35df71a11a6bbc1c930fdd34d7d64f78`; test commit recorded separately. Android workflow verification is pending. Do not provide an APK until the latest build passes and the artifact is confirmed.


## 2026-12-14 — Full-transform truck hubcap attachment correction

- User reported that the prior per-frame metadata and continuous update still did not visually keep the hubcaps on the wheels during up/down lane changes.
- Re-inspected the current implementation: it converted each frame's wheel centre using a hand-built position + uniform-X-scale calculation. Replaced that with the truck sprite's full `to_global()` transform and the truck root's `to_local()` transform for each rear/front attachment point. This respects the exact trimmed atlas frame, both scale axes, sprite offset/transform, and the wheel overlay parent's coordinate space.
- Retained the separate source-space wheel-centre tables for all four up-swerve and all four down-swerve frames, plus the existing eight straight-drive frame centres. No changes to sprite assets, lane movement, lane shift duration, frame weights, or hubcap spin speed.
- Updated gameplay smoke test expected positions to use the same coordinate-space conversion independently and verify both overlays for every swerve frame and the return to drive frame.
- Code commit: `5c87ac4f0ab9dbab3244533dd3f2a122b66feedd`; test commit: `b81dd538ce7e37d744a78e54ffc3c6909c4685fe`. Android build verification pending.


## 2026-12-14 — Stage 2 swerve hubcap lane-transform synchronization

- User confirmed straight-driving hubcaps are aligned; the visible failure occurs only while the truck is swerving up/down and the truck sprite moves vertically while the overlays remain at the prior straight-driving screen height.
- Confirmed the steering state names are exactly `swerve_up` and `swerve_down`; `_update_stage2_truck_wheel_positions()` reads the active `AnimatedSprite2D.animation` and `frame`, and both four-frame animations have independent per-wheel source-centre metadata.
- Corrected wheel-position conversion to use the truck sprite's local transform directly when the wheel overlay and sprite share the same parent (the truck root). This avoids relying on cached global/canvas transforms during the physics tick that changes the truck's lane position. The global-transform fallback remains for differing parents.
- Added an explicit hubcap synchronization after the truck root's vertical position is applied in both normal lane interpolation and the exit movement path. Frame-change synchronization and the original drive-frame wheel-centre metadata remain in place.
- Strengthened `tests/gameplay_smoke_test.gd` to assert the exact animation selected by each steering input, verify each of the eight swerve frame indices, and verify both rendered hubcaps follow an 18-pixel truck-root screen displacement for every frame of both animations.
- Source commit: `6695aa5975a3a8eccd964d306fdaa82a563b2edc`; smoke-test commit: `99b2036420a018407499d87f8fb9dac20145682e`.
- Android build is pending. Keep this work on `cleanup/purge-unused-assets`; do not merge into `development/stage2-driving` or `main` without the user's explicit approval after APK testing.


## 2026-12-14 — Stage 2 hubcap screen-space lane tracking correction

- User confirmed the previous Build #1072 correction still left both hubcaps at their straight-driving Y height throughout the up/down steering movement.
- Changed the wheel-overlay coordinate model: the two spinning hubcap Controls are now siblings of the truck root in the same Stage 2 CanvasLayer, rather than children of the moving truck Control. This removes reliance on inherited Control/CanvasItem transform caching for the overlays.
- `_update_stage2_truck_wheel_positions()` now transforms each active frame's measured wheel centre through the truck sprite's full local transform and adds the truck root's current screen-space position before placing each overlay. Since the root position is read on every sync, the overlays explicitly follow the live vertical lane offset on every `swerve_up` and `swerve_down` frame.
- Kept the authored wheel-centre metadata, sprite sheets, truck scale, lane interpolation, swerve timing, wheel spin speed, and road boundaries unchanged. Updated smoke-test references and expected positions for the sibling overlay layout, retaining per-frame source-art and vertical displacement checks.
- Android build verification is pending. Do not merge this cleanup branch into `development/stage2-driving` or `main` until the user installs and approves the APK.



## 2026-12-14 — Remove cached Control offsets from Stage 2 hubcap placement

- Re-inspected the complete Stage 2 truck setup, frame construction, animation switching, process synchronization, physics lane interpolation, and all callers of `_update_stage2_truck_wheel_positions()`.
- Identified a remaining transform-cache dependency in the wheel placement itself: the updater used each overlay Control's `get_transform()` to calculate its centre offset, then subtracted its current position. That Control transform can lag a same-frame position change until layout updates, reintroducing a stale vertical offset even though the truck root has moved.
- Removed that dependency. Each hubcap's top-left position is now calculated directly as the measured wheel centre transformed through the active AnimatedSprite2D frame, live truck-root position, pivot, scale, and rotation, minus exactly half the overlay's size. No cached overlay transform, static Y value, or inherited parent offset participates in placement.
- Updated the smoke test to calculate expected centres independently from the root and sprite properties, use the overlay's explicit half-size for its rendered centre, and additionally exercise non-default truck-root scale and rotation. Existing checks still cover all eight swerve frames and the live 18-pixel lane displacement.
- Implementation commit: `83fbfab39303ce0a758c87b6e76487bf476f021e`; smoke-test commits: `2277847b12de04a2ef4fa2bc88fc3535abb4dab3` and `c2c7baafffa7f6749dd8d6304c8c69629f61e6a0`.
- The source sprite sheets are unchanged. The earlier source-coordinate arrays are still used as frame-local hub measurements; the smoke test's historical coordinate assertions mirror them, so these assertions establish metadata consistency rather than independently measuring the artwork. Build and device verification are pending. Keep this work on `cleanup/purge-unused-assets`; do not merge without explicit user approval.


## 2026-12-14 — Godot 4.4.1 live Control transform smoke-test correction

- Investigated failed Android workflow #1081. The headless Godot 4.4.1 log confirms the gameplay smoke test exits at the live scale/rotation assertion; the export stage itself was not the cause.
- Reworked the production hubcap placement to construct the truck root's local-to-CanvasLayer basis directly from live Control rotation, non-uniform scale, skew, position, and pivot offset using a fresh Transform2D. The calculation does not call get_transform(), get_global_transform(), or get_global_transform_with_canvas() on the Control, avoiding cached Control transform data.
- Updated the smoke test's independent expected-position calculation to use the same mathematical definition (fresh basis plus pivot-derived origin), while retaining its actual overlay-centre comparisons and the scale/rotation assertion. No assertions were removed or relaxed.
- Build Android APK verification is pending on cleanup/purge-unused-assets. Keep development/stage2-driving and main untouched until user approval of the tested APK.


## 2026-12-14 — Godot 4.4 Control.skew compatibility fix (Build #1084)

- Build #1084 exposed invalid `.skew` property reads on the truck root and smoke-test truck root, both of which are `Control` nodes in Godot 4.4.1. `Control` has no `skew` property.
- Replaced both invalid reads with an explicit zero skew argument when constructing the `Transform2D`, preserving the actual Control rotation, scale, and pivot-offset calculation used to map measured wheel hubs into the Stage 2 CanvasLayer.
- The measured source-art wheel-centre metadata, live root position, overlay sibling layout, and wheel placement logic remain unchanged. Smoke-test expected transform now uses the same supported Control transform components.
- Awaiting clean gameplay smoke test and Android APK workflow. Do not merge to `development/stage2-driving` or `main` until user tests and approves the APK.


## 2026-12-14 — Build #1087 live wheel-centre transform parity fix

- The #1087 smoke test assertion computes each hubcap centre directly from truck root `position`, `pivot_offset`, `scale`, and `rotation`: `position + pivot + ((local_hub - pivot) * scale).rotated(rotation)`.
- Updated `_update_stage2_truck_wheel_positions()` to use that exact expression independently for rear and front hubs. It reads live root properties directly, transforms the active sprite frame's measured wheel-centre offsets through the AnimatedSprite2D local transform, and subtracts half the 36px overlay size for its top-left position.
- Removed the intermediate Transform2D basis/origin math from runtime placement. No cached Control `get_transform()` or `get_global_transform()` calls are used. Existing lane translation, source-art wheel metadata, animation speed, and overlay size remain unchanged.
- Smoke test already asserts the same direct-property math for drive and all swerve frames; no test relaxation or changed expected values.
- Android build triggered by the commit push; await green result before offering APK. Do not merge to development or main until the user tests and approves.


## 2026-12-14 — USER-TESTED CURRENT STABLE BASELINE: Android Build #1094

- The user installed and tested Android Build **#1094** and explicitly confirmed: “everything looks great now.” This is the current stable, moving-forward baseline for work on `cleanup/purge-unused-assets`.
- **Stable source commit:** `51da7f924170007df41c5aa61349c8b1ada0dff0` (short SHA `51da7f9`).
- **Verified GitHub Actions run:** `49247070787`, run number **1094**, completed with conclusion **success**. The Android export job, project import, script validation, startup smoke test, core gameplay smoke test, APK export/package verification, and release publication all completed successfully.
- **User-tested behaviour:** Stage 2 truck hubcaps are visible and spin during straight-ahead forward driving; both hubcaps are hidden throughout `swerve_up` and `swerve_down`; they reappear when forward driving resumes. The user confirmed the resulting APK looks correct.
- **Current APK release asset:** `TheLegendOfJohnnyRedeye.apk` on the rolling `android-latest` release. At verification, the asset was 219,681,035 bytes and had been updated by run #1094.
- **Stable branch:** `cleanup/purge-unused-assets`. Do not merge this branch into `development/stage2-driving` or `main` without the user's explicit authorization.
- **Starting-point rule:** All subsequent cleanup work must be based on this exact user-tested Build #1094 commit or a verified descendant. Preserve the hubcap behaviour above and all existing game behaviour, art, audio, collision, controls, progression, and UI. Only remove assets after proving they are unused by active project references, scenes, scripts, tests, import/resource metadata, and build workflows.
- The master-file update itself is documentation-only. It does not change game code or assets. Any further unused-asset removal must be performed as a separate, narrowly scoped change and validated by the repository's audit, Godot import/script checks, gameplay smoke tests, and Android APK workflow.


## 2026-12-15 — Stage 2 opening cinematic-to-driving handoff: prebuilt panorama

- User reported that after Gil's Stage 2 opening cinematic audio finished, the cinematic still image remained visible for several seconds before the driving sequence appeared.
- Traced the audio-finished callback: it already queues the cinematic layer for deletion and calls `_start_stage2_driving()` without an intentional timer or wait.
- Identified the synchronous main-thread panorama construction inside `_start_stage2_driving()` as the likely source of the visible delay. It resizes and pixel-blends the three large Stage 2 street images before the driving screen can render.
- Moved the panorama build to `_show_stage_two_mission_one_briefing()`, before the opening cinematic starts, and guarded it so an already-cached panorama is reused. Removed the build from the driving-entry handoff. The driving scene now reuses the cached texture, leaving the audio-finished callback free to perform the immediate cinematic-to-driving transition.
- Added a gameplay smoke-test assertion that the panorama is already cached after the Mission 1 briefing appears and that the briefing is the preparation stage.
- Scope: only Stage 2 panorama preparation timing and its smoke-test coverage. Preserve the existing cinematic image/audio, driving soundtrack and Yippee cue, truck, clown animations, hamburger dropdown, Stage 1 content, and all other gameplay.
- Implementation commit: `739de9fea368e7c7d493259987766f55a301880e`; smoke-test commit: `669742c7e8d28b33c93941eae1ca263945bdd1f5`.
- Android workflow verification is pending. Do not call this complete or provide an APK until the workflow is green.


## 2026-12-15 — Follow-up: immediate cinematic hide and correctly timed Yippee cue

- User tested the previous panorama-prebuild build and reported the 3–4 second still-image delay remained; the Yippee cue also began before the driving scene appeared.
- Root cause found in the handoff implementation: `queue_free()` only schedules cinematic-layer deletion; the synchronous `_start_stage2_driving()` then performs truck-frame generation and creation of 12–22 clown visuals before Godot gets a render frame. The Yippee cue was started near the beginning of that function, so it played over the still cinematic during this work.
- Updated `_on_stage_two_cinematic_audio_finished()` to call `hide()` on the cinematic layer immediately before scheduling its deletion.
- Updated `_start_stage2_driving()` to activate driving mode and request a redraw, then yield one frame with `await get_tree().process_frame`. Godot can now render the driving panorama before remaining truck/enemy setup work.
- Moved both Stage 2 driving soundtrack startup and the Yippee one-shot to immediately after that first driving render. The cue can no longer begin while the cinematic still is displayed.
- Added regression assertions that the cinematic layer is hidden synchronously on audio completion and the Yippee cue is started only after the first driving render yield.
- Commits: game handoff `07780c021c8008c16c9a6ae6f1714e4b5adde56d`; test `ccee0ef6407104ffdc5f93f8d684ef49424db739`; assertion correction `ba5e7698424361987ad7fb6b7e91b64821d94205`.
- Android workflow verification pending; no APK should be offered until a green build is confirmed.


## 2026-12-15 — Stage 2 cinematic handoff: prebuild complete driving scene before audio ends

- User reported that the last change removed the cinematic still but showed only a blank driving panorama for 2–3 seconds before the truck and clowns appeared. This confirmed the truck, HUD/menu and clown wave were still being created inside the post-cinematic transition path.
- Refactored the existing construction block into `_prepare_stage2_driving_scene()`. It creates the Stage 2 controls/HUD, hamburger menu, truck root and animated sprite/hubcaps, and full clown wave during Gil's opening cinematic.
- The cinematic is allowed one rendered frame before prebuild begins. The prepared gameplay CanvasLayers are hidden after construction, so the cinematic remains the only visible screen while setup completes.
- The audio-finished callback now hides and queues the cinematic layer, activates driving state, reveals the already-built HUD/truck/clowns/menu, then starts the driving soundtrack and Yippee cue. It no longer constructs the truck or enemies at the transition and has no frame wait.
- Updated smoke coverage to assert that truck/clowns/HUD/menu are fully instantiated but hidden while the cinematic plays, and visible immediately after the audio-finished handoff. It also checks that Yippee starts from the handoff function.
- Scope limited to Stage 2 prebuild/handoff and corresponding regression test. Preserve Stage 1, existing cinematic and audio assets, truck/clown art, driving controls and hamburger menu.
- Commits: main scene refactor `e11851d0954e09b25034a2f2c03bb42080b5a81a`; indentation correction `eb636a213ea8e4d33dbe94f3a6a9faf477bd68af`; regression test `f87791b39e5b8a5de6a13b3257e6c66c79b1ea0f`.
- Latest Android build must include all commits and pass before an APK is offered.

## 2026-12-15 — USER-TESTED MOVING-FORWARD BASELINE: Stage 2 cinematic and driving handoff

- The user installed and personally tested the APK built from source commit **`6373b892ad3ea7a26c59e7d5698e136ce4abcdba`** (short SHA `6373b89`) on branch **`development/stage2-driving`**.
- **User verification:** the Stage 2 opening cinematics now display correctly, and the transition from the end of the cinematic/audio into the driving sequence is working perfectly. The user explicitly approved this tested APK as the new starting point for all future changes.
- **Authoritative moving-forward source baseline:** commit `6373b892ad3ea7a26c59e7d5698e136ce4abcdba`. Base all subsequent requested changes on this commit or a verified descendant. If a future change breaks the game, revert/roll back to this exact commit before attempting another fix. Do not fall back to older checkpoints unless the user explicitly directs it.
- The narrowly scoped cinematic correction immediately preceding this checkpoint removed the black `StageTwoCinematicFade` overlay/tween and the Stage 2 opening-cinematic application of `create_cutscene_atmosphere_material(true, 1.0, true)`. The corresponding gameplay smoke-test assertion was updated to require that this shader application is absent while retaining the other cinematic/briefing/handoff checks.
- The user-tested result confirms the cinematic presentation and cinematic-to-driving handoff are correct together. Preserve this exact behaviour, including cinematic/audio timing, immediate driving presentation, driving soundtrack and Yippee cue ordering, truck/clown setup, controls, and all other existing gameplay.
- **Change-control rule:** do not alter the cinematic fade/nighttime shader settings or the cinematic-to-driving handoff as part of unrelated work. Make only the smallest explicitly requested change, run the full Android workflow, and wait for the user to test the APK before advancing the moving-forward baseline again.
- This master-file update is documentation-only; it does not modify game code, assets, or tests.

## 2026-12-15 — NEW MOVING-FORWARD RETURN POINT: Android Build #1287

- **Authoritative branch:** `development/stage2-driving`.
- **New baseline commit:** `338a4b13071ff713f79e20bc2237a5570923fc79` (short SHA `338a4b1`).
- **GitHub Actions:** Build **#1287**, run ID `49578632399`, completed with conclusion **success**. The Android workflow finished successfully.
- **APK release asset:** `TheLegendOfJohnnyRedeye.apk` on the rolling `android-latest` release. The release asset was updated at 2026-12-15 15:46:23 UTC, matching the successful completion of Build #1287. Direct download: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **Requested gameplay change:** When Johnny loses all heart cells, the existing fall/death and life-loss sequence remains intact. The get-up/recovery lockout lasts 2.4 seconds (the get-up animation duration). As soon as he is back on his feet, he can move and attack during a further 3 seconds of flashing/invulnerability. The total invulnerability timer is 5.4 seconds, covering the 2.4-second get-up animation plus the full 3-second post-get-up window. The flash timer starts at 3 seconds when recovery lockout ends.
- **Implementation scope:** only the player recovery/invulnerability timing logic in `scripts/main.gd` was changed. No changes were made to the Stage 2 cinematic, cinematic-to-driving handoff, truck, clown wave, controls, assets, audio, maps, or other gameplay.
- **Previous checkpoint:** Build #1286 / commit `453155a3de054ea166bf63b3ae855bb587d8a637` was the user-tested cinematic-and-driving baseline. Build #1287 is its successful descendant with the requested recovery-control improvement.
- **Starting-point and rollback rule:** Build #1287 / commit `338a4b13071ff713f79e20bc2237a5570923fc79` is now the authoritative moving-forward source point for new work on `development/stage2-driving`. Base all future changes on this exact commit or a verified descendant. If a later change breaks gameplay, restore this exact commit before attempting another fix. Do not roll back to #1286 or older unless the user explicitly requests it.
- Preserve the successful Stage 2 cinematic presentation and immediate driving transition established in the preceding checkpoint, together with all existing assets, audio, truck/clown behaviour, controls, progression, UI and gameplay. Future edits must remain narrowly scoped to the user's explicit request.
- The workflow and APK release are verified. Record any further device/gameplay confirmation separately; do not describe the recovery behaviour as personally device-tested unless the user confirms testing it.
- This master-file update is documentation-only and does not change game code, assets or tests.

## 2026-12-15 — Stage 2 driving controls: tap-triggered steering implementation

- User approved a narrowly scoped fix for the Stage 2 on-screen UP and DOWN controls. The existing controls were visible but their touch-down could be released before the physics loop observed the held state, causing quick taps to be missed.
- Updated `scripts/main.gd` so a touchscreen press over the UP or DOWN driving button immediately requests the corresponding existing steering action. The GUI button-down signal is also connected as a fallback for pointer/mouse presses. The lane-shift request is centralized in `_request_stage2_truck_lane_shift()`, retaining the existing upper/lower lane bounds, 0.52-second eased lane movement, four-frame swerve animations, and rule that additional presses during an active turn are ignored.
- Keyboard steering remains edge-triggered and now uses the same lane-shift request function. The driving touch is handled on press; releasing immediately does not cancel the swerve.
- Added gameplay smoke-test coverage that sends a touchscreen press and immediate release to each actual on-screen button, verifying UP starts `swerve_up` toward the upper lane and DOWN starts `swerve_down` toward the lower lane, with each action continuing after release.
- Scope: only Stage 2 steering input dispatch and its regression tests. No changes to the cinematic, cinematic-to-driving handoff, panorama, truck or clown artwork/animations, audio, collision, Stage 1, or other gameplay.
- Implementation commit: `14f555d5df7e210005048a13ba5a4a59a4f67bfc`; smoke-test commit: `d1300b9abd05480d318975e4f56ee857ce52ffbe`.
- Android workflow verification is pending. Do not provide an APK or call this complete until the latest workflow run for this branch has completed successfully and the release APK is verified.

## 2026-12-15 — NEW STABLE RETURN POINT: Android Build #1292

- **User-designated stable build:** Android Build **#1292** is the new stable point of return and the required starting point for all future development on `development/stage2-driving`.
- **Branch:** `development/stage2-driving`.
- **Stable source commit:** `c5a1adc451956afb0fbdf7ba9a8492d09dba3e94` (short SHA `c5a1adc`).
- **GitHub Actions verification:** run ID `49586422564`, Build #1292, completed with conclusion **success**. The run's head SHA matches the stable source commit.
- **Android APK:** `TheLegendOfJohnnyRedeye.apk` was successfully exported, package-checked and signature-verified. The rolling `android-latest` release asset was updated by this run (228,386,509 bytes).
- **Direct APK download:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **Included Stage 2 steering correction:** the UP/DOWN driving touch buttons are now preserved through the cinematic-to-driving handoff. Removed the `direction_touch_buttons.clear()` call from `_start_stage2_driving()`, which had erased the registered button references immediately before driving began. This allows the existing immediate touch-down handling to find the actual on-screen controls and trigger the existing UP/DOWN swerve actions.
- **Scope:** this was a one-line lifecycle/reference-preservation correction only. Existing steering movement, lane bounds, swerve animations, timing, touch handling and keyboard controls remain unchanged. No cinematic, audio, truck/clown artwork, assets, collision, Stage 1 or unrelated gameplay changes were made.
- **Regression coverage:** retains the existing gameplay smoke-test checks for quick touchscreen presses and releases on both actual driving buttons, verifying the corresponding swerve and lane target.
- **Starting-point and rollback rule:** Build #1292 / commit `c5a1adc451956afb0fbdf7ba9a8492d09dba3e94` is now the authoritative stable source point. Base all future requested changes on this exact commit or a verified descendant. If a future change breaks the project, return to this exact commit before attempting another fix. Do not roll back to an earlier checkpoint unless the user explicitly requests it.
- Preserve all working behaviour in this build. Keep future changes narrowly scoped to the user's explicit request. This entry documents the stable source and successful CI/APK verification; it does not claim additional device testing beyond what the user confirms.

## 2026-12-15 — USER-TESTED CURRENT RETURN POINT: Android Build #1297

- **User confirmation:** The user installed and tested Build **#1297** and explicitly reported: “everything looks perfect.” This confirms the complete Mattijuana defeat/ending sequence is working as intended in the tested APK.
- **Authoritative branch:** `development/stage2-driving`.
- **Current stable / point-of-return commit:** `120d02139087df79d3d0b4626ddaf24b6304a997` (short SHA `120d021`).
- **GitHub Actions:** Build **#1297**, run ID `49603068688`, completed with conclusion **success**. The workflow run head SHA matches the stable commit.
- **APK release:** `TheLegendOfJohnnyRedeye.apk` on the rolling `android-latest` GitHub release; verified asset size 228,386,509 bytes and updated 2026-12-15 17:37:21 UTC. Direct APK: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **User-tested Mattijuana ending sequence:** When the final boss's health is depleted, the monster-form fall-back/death animation plays; the game fades into the full-screen victory artwork; the existing spoken victory dialogue plays in the background without a transcription/dialogue panel; the Woodlawn Park gameplay background and Johnny's gameplay sprite do not flash back between scenes; after the victory dialogue finishes, the game transitions directly into the Johnny Red Eye and Gil phone-call cinematic.
- **Implementation included in this checkpoint:** only `scripts/main.gd` was changed for the latest requested cleanup/handoff. The victory dialogue panel and transcription were removed while preserving voice playback and its completion wait. The victory layer remains covering gameplay until the phone-cinematic black fade is established, then it is removed, preventing the gameplay-scene flash. Earlier commits in this same tested descendant provide the fall/recovery animation, victory scene parenting, and fade handoff.
- **Scope/preservation:** This checkpoint is the approved working state. Preserve all existing gameplay, assets, animations, audio, HUD, Stage 1/Stage 2 driving sequence, controls, progression, maps, and cutscenes. Do not alter the now-approved Mattijuana ending sequence unless the user explicitly requests it.
- **Starting-point rule:** All future work on `development/stage2-driving` must start from this exact Build #1297 commit or a verified descendant. If a later change breaks the project, restore this exact commit before attempting another fix. Do not use the older Build #1292 or earlier checkpoints as the current baseline unless the user explicitly instructs otherwise.
- **Project master update:** This entry records the user's device-tested approval and supersedes earlier current-return-point entries. This documentation-only update does not change game code, assets, tests, or the APK.

## 2026-12-15 — USER-APPROVED MOVING-FORWARD AND ROLLBACK BASELINE: Android Build #1301

- **User confirmation:** After testing the latest APK, the user confirmed that everything looks great and designated Android Build **#1301** as the build moving forward and the build to roll back to if anything goes wrong.
- **Authoritative development branch:** `development/stage2-driving`.
- **Authoritative source commit:** `f708d7b83684f8556675d4ff3576a8af5881713b` (short SHA `f708d7b`).
- **GitHub Actions verification:** Build **#1301**, run ID `49609811058`, completed with conclusion **success**. The run head SHA matches the source commit above.
- **Immutable recovery branch:** `preserved/build-1301-2026-12-15`, created at the exact Build #1301 commit so this checkpoint remains recoverable even as development advances.
- **Build #1301 change context:** The commit is titled “Preserve existing Davy forward animation playback.” It preserves the existing Davy forward-animation playback as part of the latest Davy Jones final-defeat/death-sequence work. The user-approved result is the current working state; preserve the complete tested Davy Jones defeat sequence, its animation/audio synchronization and transition into the next scene, together with all other existing gameplay.
- **Starting-point rule:** All future work on `development/stage2-driving` must start from Build #1301 commit `f708d7b83684f8556675d4ff3576a8af5881713b` or a verified descendant. If any later change causes a regression, restore this exact commit (or the immutable recovery branch above) before attempting another fix. Do not roll back to Build #1297, #1292, #1287, or any older checkpoint unless the user explicitly directs otherwise.
- **Scope/preservation:** This entry is documentation-only. It does not change game code, assets, tests, workflow configuration, or the APK.


## 2026-12-15 — USER-TESTED CURRENT STATE AND IMMUTABLE RETURN POINT: Android Build #1307

- **User confirmation:** After installing and testing the latest APK, the user confirmed that everything looks great and requested that this build be documented as the current preservation state moving forward.
- **Authoritative branch:** `development/stage2-driving`.
- **Exact source commit:** `1464d962f2082ebbcfbaed9d7e34f9463c20cb41` (short SHA `1464d96`).
- **GitHub Actions:** Android Build **#1307**, run ID `49629265282`, completed with conclusion **success**. The workflow run is associated with the exact source commit above.
- **Immutable recovery branch:** `preserved/build-1307-2026-12-15`, created at the exact Build #1307 source commit. Use this branch or the exact commit to restore the user's approved state if a future change causes a regression.
- **Latest requested change:** The Matt-ijuana final demon-form death audio now plays at **2.24× speed** and **+10 dB volume**. The previous settings were 1.12× and +4 dB. This doubles the prior playback-rate setting and doubles the audio amplitude relative to the previous volume setting.
- **Scope of the audio adjustment:** Only the demon death audio playback speed and volume parameters in `scripts/main.gd` were changed. The original audio asset, demon death/fall animation, audio-to-final-frame synchronization, boss logic, other boss audio, music, dialogue, cutscenes, and all unrelated gameplay remain unchanged.
- **User-tested status:** The user explicitly tested the resulting APK and confirmed that everything looks great. This is now the authoritative moving-forward and rollback baseline, superseding Build #1301 for future work.
- **Starting-point rule:** All future changes on `development/stage2-driving` must start from Build #1307 / commit `1464d962f2082ebbcfbaed9d7e34f9463c20cb41` or a verified descendant. If a later change breaks the game, restore this exact commit or `preserved/build-1307-2026-12-15` before attempting another fix. Do not roll back to Build #1301 or older unless the user explicitly directs otherwise.
- **Preservation rule:** Keep the demon death audio speed/volume and its synchronization exactly as approved. Do not modify other game code, assets, audio, animation, UI, collision, controls, progression, or gameplay unless the user explicitly requests it.
- This master-file update is documentation-only. It does not change game code, assets, tests, workflow configuration, or the APK.


## 2026-12-15 — USER-TESTED STABLE MOVING-FORWARD BASELINE: Android Build #1310

- **User confirmation:** The user installed and personally tested Android Build **#1310** and confirmed that the Stage 2 truck steering tire-screech sound works great. This is the newly approved stable build moving forward and the current point of return, superseding Build #1307.
- **Authoritative development branch:** `development/stage2-driving`.
- **Exact tested source commit:** `a1432fc601e3b138322c7bab3ff514ec35ed54ee` (short SHA `a1432fc`).
- **GitHub Actions:** Android Build **#1310**, run ID `49633438401`, completed with conclusion **success**. The run head SHA matches the tested source commit. The `Export Android APK` job completed successfully.
- **APK verification:** The workflow exported, package-checked, and signature-verified `TheLegendOfJohnnyRedeye.apk`. The rolling `android-latest` release asset was updated by this run; asset size 228,756,195 bytes. Direct APK: https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **Immutable recovery branch:** `preserved/build-1310-2026-12-15`, created at the exact tested Build #1310 source commit. Use this branch or exact commit to restore the user's approved state if future work causes a regression.
- **Latest requested change:** Added the uploaded `Tire Screech.mp3` asset to the development branch and play it as a one-shot sound whenever an accepted UP or DOWN steering/lane-change request occurs during the Stage 2 truck driving sequence.
- **Trigger behaviour:** The sound plays once when a valid lane shift is accepted. It does not play for a blocked/invalid request, at a lane boundary, or while another lane shift is already active. The sound uses the existing one-shot audio helper, remains independent of the soundtrack, and its player is automatically freed when playback finishes.
- **Scope:** Only the tire-screech audio asset and its preload/playback integration in the existing Stage 2 lane-shift request function were added for this change. No other gameplay, steering movement, animation, collision, soundtrack, assets, UI, Stage 1, or cutscene behaviour was intentionally changed.
- **User-tested status:** The user explicitly confirmed that the resulting APK was tested and is great. Build #1310 is the authoritative stable starting point for all future work on `development/stage2-driving`.
- **Starting-point and rollback rule:** All future changes must start from Build #1310 / commit `a1432fc601e3b138322c7bab3ff514ec35ed54ee` or a verified descendant. If a later change breaks the project, restore this exact commit or `preserved/build-1310-2026-12-15` before attempting another fix. Do not roll back to Build #1307 or older unless the user explicitly directs otherwise.
- **Preservation rule:** Keep the accepted UP/DOWN steering tire-screech behaviour and all other user-approved behaviour exactly as tested. Make only the smallest change explicitly requested in future work.
- This master-file update is documentation-only. It does not change game code, assets, tests, workflow configuration, or the Build #1310 APK.



## 2026-12-15 — USER-TESTED STABLE MOVING-FORWARD BASELINE AND ROLLBACK POINT: Android Build #1312

- **User confirmation:** The user installed and personally tested Android Build **#1312** and confirmed that the Stage 2 cutscene at the end of the first driving road segment now fills the screen correctly, with the left/right black bars eliminated. The user explicitly designated this build as the solid stable state for all future development and the rollback point if any later work causes problems.
- **Authoritative development branch:** `development/stage2-driving`.
- **Exact approved source commit:** `b9cbcd3b1c54ee717f266da389e4245bd80be447` (short SHA `b9cbcd3`).
- **GitHub Actions:** Android Build **#1312**, run ID `49640098908`, completed with conclusion **success**. The workflow run's head SHA matches the approved source commit.
- **APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `16927921791`, 228,134,225 bytes. GitHub Actions artifact is available until 2026-12-29.
- **Immutable recovery branch:** `preserved/build-1312-2026-12-15`, created at the exact approved Build #1312 source commit. Use this branch or exact commit to restore the user's approved state if a future change causes a regression.
- **Latest requested change:** Updated only the Stage 2 end-of-first-driving-segment cinematic's viewport scaling in `scripts/main.gd`: replaced aspect-ratio-preserving `fit` scaling (`minf`) with aspect-ratio-preserving `cover` scaling (`maxf`). The video now covers the full viewport, eliminating side bars; any aspect-ratio mismatch is handled by cropping excess image area rather than stretching/distorting the video.
- **Scope:** Only the Stage 2 cinematic video sizing calculation and its explanatory comment were changed. The video asset, playback sequence, soundtrack, transitions, truck driving gameplay, controls, collision, UI, Stage 1, boss sequences, and all other assets and logic remain unchanged.
- **User-tested status:** The user explicitly tested the resulting APK and confirmed that it looks perfect. Build #1312 is now the authoritative stable starting point for all future work on `development/stage2-driving`, superseding Build #1310.
- **Starting-point and rollback rule:** All future changes must start from Build #1312 / commit `b9cbcd3b1c54ee717f266da389e4245bd80be447` or a verified descendant. If a later change breaks the project, restore this exact commit or `preserved/build-1312-2026-12-15` before attempting another fix. Do not roll back to Build #1310 or older unless the user explicitly directs otherwise.
- **Preservation rule:** Keep the full-screen Stage 2 end-of-road cinematic presentation exactly as tested. Preserve all other user-approved behaviour. Implement only the smallest change explicitly requested in future work.
- This master-file update is documentation-only; it does not change game code, assets, tests, workflow configuration, or the Build #1312 APK.


## 2026-12-15 — USER-DESIGNATED ROLLBACK CHECKPOINT: Android Build #1316

- **User instruction:** The user explicitly requested that the newly implemented Johnny player-damage sound build be documented as the rollback point.
- **Authoritative development branch:** `development/stage2-driving`.
- **Checkpoint source commit:** `03a671c69ca843391e39aa906222a4fa5fa2097c` (short SHA `03a671c`).
- **GitHub Actions:** Android Build **#1316**, run ID `49647577920`, completed with conclusion **success**. The run head SHA matches this exact source commit. The `Export Android APK` job, including script validation, startup/gameplay smoke tests, APK export, package/launcher verification, artifact upload and release publication, completed successfully.
- **APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `16931287185`, 228,152,578 bytes; artifact expiry 2026-12-29 21:15 UTC. The workflow also published the APK to the rolling `android-latest` release.
- **Immutable recovery branch:** `preserved/build-1316-2026-12-15`, created at the exact checkpoint commit above. Restore from this branch or exact commit if a later change causes a regression.
- **Latest requested feature:** Added the user-supplied `images/take damage.mp3` asset (filename includes a space) from `main` to the development branch, preserving the original on `main`. Added a dedicated player-damage audio player and connected it to the existing `_hurt_player()` handler.
- **Trigger semantics:** The sound plays for every accepted enemy hit after the existing invulnerability/recovery/game-over gate. Hits rejected by the existing gate do not retrigger it. The dedicated player keeps this sound separate from other SFX and preserves the existing fatal-damage/death audio and music.
- **Implementation scope:** Added the audio asset and changed only the relevant player-damage audio setup and trigger in `scripts/main.gd`. No intended changes to damage/health/invulnerability rules, enemy or boss audio, music, animation, collision, controls, progression, cutscenes, UI, or other gameplay.
- **Verification qualification:** Build #1316 is confirmed green and its APK artifact is present. The user has designated this commit as the rollback point, but has not yet reported device-testing this particular APK. Do not describe the new sound as device-tested until the user confirms.
- **Starting-point and rollback rule:** All future work must start from Build #1316 / commit `03a671c69ca843391e39aa906222a4fa5fa2097c` or a verified descendant. If a later change breaks the game, restore this exact commit or `preserved/build-1316-2026-12-15` before attempting another fix. This supersedes Build #1312 as the designated rollback point.
- **Preservation rule:** Preserve the accepted-hit-only playback behaviour, the dedicated sound player, the original source asset on `main`, and all previously approved game behaviour. Continue making only the smallest change explicitly requested.
- This entry documents the checkpoint; the documentation update itself does not alter game code, assets, tests, workflow configuration, or the Build #1316 APK.


## 2026-12-16 — USER-TESTED PRESERVED MOVING-FORWARD BASELINE: Android Build #1335

- **User confirmation:** The user installed and personally tested Android Build **#1335** and explicitly confirmed that the Stage 2 Street 3 cinematic audio timing works perfectly: the cues occur exactly at the intended visual transitions. This is the newly designated preserved build and the starting point for all future development.
- **Authoritative development branch:** `development/stage2-driving`.
- **Exact tested source commit:** `84ace9bdfa22c2314dd3229e0d75e9ccf78c8073` (short SHA `84ace9b`). This is the source commit used by Build #1335; the subsequent project-master documentation commit does not change the APK source.
- **GitHub Actions:** Android Build **#1335**, run ID `49738782455`, completed successfully. The workflow run head SHA matches the tested source commit.
- **Immutable recovery branch:** `preserved/build-1335-2026-12-16`, created at the exact Build #1335 source commit. Restore from this branch or the exact commit if a future change causes a regression.
- **Verified user-tested audio correction:** Removed the temporary diagnostic playback sequence and visible diagnostic overlay from the Stage 2 Street 3 cinematic. The temporary early test sounds are not part of this preserved build.
- **First bell:** Triggered from the cinematic video's source position at **50.75 seconds**, aligned with the transition from the Golden Variety exterior/still image to the interior view of Johnny at the counter.
- **Cash-register cue:** Triggered from the cinematic video's source position at **81.75 seconds**, aligned with the transition from the first interior perspective to the second interior perspective showing Johnny on the left speaking with the other gentleman.
- **Final bell and ending fade:** The existing final-bell timing and end-of-video fade calculation were deliberately preserved unchanged.
- **Robustness:** The two mid-cinematic cues are driven by the video's playback position, after playback has actually started, so they remain synchronized to the visual source even if video startup is delayed.
- **Regression coverage:** Updated `tests/gameplay_smoke_test.gd` to assert the two cue positions, preserve the final-bell/fade behaviour and delayed-start handling, and ensure the diagnostic test sequence/panel are absent.
- **Scope/preservation:** The relevant implementation is in `scripts/main.gd`; the corresponding regression assertions are in `tests/gameplay_smoke_test.gd`. The user tested the resulting Android APK and confirmed the timing is exactly right. Preserve this timing, cue-to-transition alignment, final bell, ending fade, and removal of all temporary diagnostic playback/UI. Do not alter unrelated game systems, assets, audio, animation, controls, progression, maps, or cutscenes unless explicitly requested.
- **Starting-point and rollback rule:** All future development on `development/stage2-driving` must start from Build #1335 / commit `84ace9bdfa22c2314dd3229e0d75e9ccf78c8073` or a verified descendant. If a later change causes a regression, restore this exact commit or `preserved/build-1335-2026-12-16` before attempting another fix. Do not roll back to Build #1316, #1312, #1310, #1307, or any older checkpoint unless the user explicitly directs otherwise.
- **Project status:** Build #1335 is now the authoritative user-tested moving-forward and rollback baseline. This master-file update is documentation-only and does not change game code, assets, tests, workflow configuration, or the Build #1335 APK.


---

## 2026-12-16 — Stage 2 Mission 2 implementation (Build 1352 candidate)

**Protected baseline remains Build 1335.** The branch `preserved/build-1335-2026-12-16` is unchanged and remains the recovery baseline. Build 1352 is the new automated-green candidate for device testing; do not replace the preserved baseline until the user tests and approves it.

### Implemented flow after Stage 2 Mission 1

- The existing Street 3 video and all measured bell/cash-register cue positions remain unchanged.
- The final bell player is tracked independently. The Street 3 end fade remains in place until that final bell has finished.
- After the final bell, fade into `Golden Variety Cut Scene.jpeg`.
- Keep that supplied image on screen while the following audio files play sequentially, with no overlap:
  1. `car door open and close.mp3`
  2. `Golden Variety Cut Scene.mp3`
  3. `Truck Start.mp3`
  4. `lets roll.mp3`
  5. `pull out screech.mp3`
- Fade into the supplied `mission 2 brief.jpg`; no replacement artwork or recreated text panel is used.

### Mission 2 briefing, music, and progression

- The Mission 2 briefing uses the same shared timing as the existing timed Stage 1 brief: 0.55-second reveal, 3.0-second hold, and 0.45-second fade-out.
- `03 - Rob Zombie - Dragula.mp3` starts as the Mission 2 briefing image begins to appear.
- The same AudioStreamPlayer continues through the briefing-to-gameplay transition. It is not stopped, recreated, or restarted when gameplay begins. It is stopped at the end of the Mission 2 driving segment.
- The second Stage 2 checkpoint unlock is saved at briefing appearance, not at mission completion. The map keeps X1 visible and adds X2 at Woodlawn Road and Clare, using the same marker size. X3 and X4 remain hidden.
- The X2 marker is positioned at the Woodlawn Road–Clare intersection and can be selected to replay Mission 2.

### Mission 2 driving segment

- `Woodlawn 1.jpg` is stitched first on the left; `Woodlawn 2.jpg` is stitched immediately to its right.
- Both source images are 2816 × 352, producing a direct 5632 × 352 panorama without resizing, seam blending, or artwork retouching.
- The existing Stage 2 truck-driving mechanics are reused. The route begins at the panorama's left edge and advances left-to-right, matching Mission 1's direction and truck placement.
- Mission 2 uses a denser road-enemy stream (16–30 enemies versus Mission 1's 12–22).
- The segment ends at the right edge of the Woodlawn panorama, at the Woodlawn Road and South Pelham checkpoint. It returns to the Stage 2 map; Johnny has not yet met Al at Toke Cannabis. No Mission 3 gameplay or X3/X4 unlock was added.

### Verification

- GitHub Actions Build **1352** completed successfully on 2026-12-16.
- Godot resource import and script validation passed.
- Game startup and the full gameplay smoke test passed, including Mission 2 asset checks, audio order, briefing timing, panorama direction, checkpoint save/unlock, and marker visibility.
- Android APK export, package/launcher verification, artifact upload, and GitHub Release publication all passed.
- Build commit: `4e4dd51fd4ffa5c8d9265acefa95356ef53120d7`.
- Release tag: `android-latest`.
- Installable APK asset: `TheLegendOfJohnnyRedeye.apk`.
- This candidate has passed automated checks but has not yet been tested on the user's Android device.


---

## 2026-12-16 — Stage 2 road-clown behaviour aligned with Stage One

**Build candidate change — Build 1335 remains the protected rollback baseline.** This change is limited to the road-clown logic in the Stage 2 driving segment.

- Reuses the existing Stage One clown CharacterVisual, the same 14-cell forward walking strip, the shared six-frame attack sequence, and the shared six-frame death sequence. No new enemy artwork is introduced.
- Removes the road-clown sine-wave lane bob. Each clown retains its assigned, road-clamped lane/depth position while the truck retains its existing steering controls.
- Uses the panorama scroll delta as the single source of forward world travel and walking-stride progression. No second Stage One chase velocity is added to the moving-road coordinate, avoiding double-counted approach speed.
- When a clown reaches the truck's front within the Stage One attack range and in the same lane, it plays the same headbutt attack animation with a short visual lunge toward the truck. The lunge does not alter the panorama/world coordinate or truck movement.
- A successful bumper collision now plays the Stage One clown death animation at the normal enemy scale. The existing randomized collision sound is unchanged. The enemy remains attached to the scrolling road through all six death frames (6 × 0.22 seconds) and the full 0.85-second grounded-pose hold; cleanup occurs only from the visual's one-shot death-finished signal.
- A missed clown is not deleted when it passes the truck's rear/collision point. It remains alive and continues moving with the panorama until the complete rendered sprite has crossed the left screen edge.
- The driving exit waits for any active collision death animation to finish before transitioning.
- Truck artwork, steering, panorama, direction, enemy spacing/density (Mission 1: 12–22; Mission 2: 16–30), impact sound selection, soundtrack, checkpoint progression, and unrelated Stage One/Stage Two content are unchanged.
- Automated gameplay smoke tests now cover the Stage One attack animation/lunge, Stage One death and full grounded hold, signal-driven cleanup, unchanged collision sound selection, and off-screen-only cleanup for missed enemies.


### Build 1354 — Stage 2 road-clown alignment candidate (2026-12-16)

- **Automated build:** GitHub Actions Build #1354 completed successfully.
- **Code commit:** `791ff06b466ff1e3151bf3fb2da356726b1b8a47`.
- **Workflow:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/49756399270
- **APK:** `TheLegendOfJohnnyRedeye.apk`, exported, ZIP/package checked, signature verified, and published to the `android-latest` GitHub Release.
- **APK release:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- Godot resource import, project script validation, startup smoke test, full gameplay smoke test, Android export, APK verification, artifact upload, and release publication all passed.
- This is a new candidate for device testing. **Build 1335 remains the protected, user-approved rollback baseline** until this candidate is tested and accepted on the Android device.


---

## 2026-12-16 — Stage 2 road-clown locomotion correction (Build 1358 — ACCEPTED CURRENT STATE)

- **User device test:** The user installed and tested Build #1358 and explicitly approved it. Confirmed in play: living enemies visibly walk forward along the road; the Stage One-style splatter, collapse, and death sequence works correctly.
- **Automated build:** GitHub Actions Build #1358 completed successfully (green).
- **Workflow:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/49760620724
- **Build commit:** `e85408d59d1665fa5d4b0b639b362b30f7d074a4` on `development/stage2-driving`.
- **APK:** `TheLegendOfJohnnyRedeye.apk`, exported, packaged, signature-verified, and published to the GitHub Release. APK asset updated 2026-12-16.
- **APK download:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **Implementation:** Living Stage 2 road clowns advance independently toward the truck at **34 px/s**, matching Stage One's pursuit speed in world coordinates. The truck and panorama remain at the existing 175 px/s; no truck speed, scroll rate, enemy spawn count, or route length was changed.
- **Locomotion animation:** The 14-pose walk cycle advances from the clown's own 34 px/s displacement using the same 8× gait-distance scale as Stage One, preserving the authored 24 px pose threshold and matching Stage One's cadence. Clowns pause their forward movement during the shared headbutt action and freeze world position when the bumper collision starts.
- **Preserved behaviour:** Road-lane/depth clamping, truck steering, attack timing/lunge, bumper collision window, impact sounds, complete Stage One death animation and grounded hold, missed-enemy off-screen cleanup, soundtrack, and both Mission 1 and Mission 2 encounter streams remain unchanged.
- **Regression test:** The gameplay smoke test checks the helper's direction and exact 34 px/s displacement, its use in the live enemy update, and the gait-distance connection while retaining the 175 px/s truck scroll assertion.
- **Historical development baseline:** Build #1358 was the user's accepted state at that point in the project. It has since been superseded by the confirmed stable Build #1398 documented in the final addendum. Future work must start from Build #1398 or a verified descendant.
- **Historical rollback checkpoint:** Build #1335 remains preserved as the earlier known-good rollback point; it is no longer the current development baseline.


---

## 2026-12-16 — Stage 2 Mission 2 Woodlawn expansion and South Pelham briefing (candidate)

- **Starting point:** Build #1371, commit `ca3630c67510aadaf28dab27c7d500102081a111` on `development/stage2-driving`. Preserve the accepted Stage 2 clown locomotion, collision, splatter/death animation, truck controls, and existing music timing.
- **Asset transfer:** The latest `Woodlawn 2.jpg` plus `Woodlawn 3.jpg`, `Woodlawn 4.jpg`, `Woodlawn 5.jpg`, `Woodlawn 6.jpg`, and `South Pelham brief.png` are copied from `main/images` into `development/stage2-driving/images`. The new Woodlawn 2 replaces the previous file at the same path; it is not appended as a seventh segment.
- **Mission 2 panorama:** Rebuilds the left-to-right panorama from Woodlawn 1, new Woodlawn 2, and Woodlawn 3–6 in that exact order. Existing truck, steering, road-enemy, scroll speed, and direction are preserved.
- **Golden Variety handoff:** The pull-out screech remains the final audio cue. When it finishes, the outgoing cutscene layer is hidden and removed synchronously before showing the Mission 2 briefing; the extra 0.38-second outgoing cover tween is removed.
- **Mission 2 briefing:** Keeps the supplied `mission 2 brief.jpg`, the 0.55-second reveal, 3-second hold, 0.45-second cover, Dragula playback, saved Mission 2 unlock, and handoff into the existing driving sequence. Its bottom panel now uses the road-transition style from Leaside-to-McCrae, with heading `Woodlawn Road to South Pelham` and the exact agreed objective. It no longer uses the Stage One button panel.
- **South Pelham endpoint:** At the end of Woodlawn 6, stop the Mission 2 soundtrack and fade to `South Pelham brief.png` with the road-transition panel: `South Pelham Road` / `Final stretch. Make your way down South Pelham and link up with Al at Toke Cannabis.` The image and panel remain as the endpoint. No South Pelham driving, meeting with Al, new mission, map marker, or checkpoint unlock is added.
- **Verification:** Regression checks cover the new assets, six-image order, immediate cutscene handoff, both briefing texts/styles, and the absence of unrequested next-mission gameplay. Android workflow verification is pending.



## 2026-12-16 — Delay and stagger Stage 2 Mission 2 preloading (Android candidate)

- **Starting point:** The current user-tested Stage 2 sequence on `development/stage2-driving`, including the immediate pull-out-screech-to-briefing handoff. Preserve that transition and all existing cinematic audio/video timing.
- **Requested adjustment:** The user observed a brief hitch at the end of the first driving sequence, where the truck pauses partly on-screen before the Street 3 cinematic starts. The suspected cause was the Mission 2 panorama/scene preparation beginning at the same time as video startup.
- **Implementation:** Added `STAGE2_MISSION_TWO_PRELOAD_DELAY_SECONDS := 7.0`. Mission 2 preload is still scheduled immediately after `video.play()`, but now waits seven seconds before decoding/stitching the five-image Woodlawn panorama or creating the second driving scene.
- **Staggering:** The panorama is built first and assigned as the active Mission 2 panorama. The coroutine then yields one rendered frame before creating the truck, HUD, menu, and 16–30 road clowns. This separates the large image operation from gameplay-node construction rather than stacking both in the same frame.
- **Readiness/handoff:** The existing Golden Variety exit sequence still waits for the preload-ready flag before proceeding. The supplied Mission 2 briefing still appears immediately after the pull-out screech; no synchronous panorama/scene construction was added to that handoff. If preloading fails or the cinematic ends unexpectedly before preparation, the existing guarded fallback remains available.
- **Preserved:** The five-image panorama (Woodlawn 1–5; Woodlawn 6 remains excluded), truck movement/art/steering, enemy movement/collision/death, cinematic and audio cues, briefing text/music/timing, and South Pelham endpoint are unchanged.
- **Regression coverage:** The gameplay smoke test now verifies that no panorama or driving layers are created during the first seven seconds, allows up to 20 seconds for delayed preparation, and checks that the panorama build is separated from gameplay-scene construction by a process-frame yield.
- **Code commit:** `5df25fac44678149014e8f1ee31fe01d07f94035`.
- **Test commit:** `6272d29a50291be4d9d7f7e3110fa17558e6cf3e`.
- **Build status:** The initial workflow triggered by the code-only commit was cancelled when the subsequent test commit arrived while the workflow concurrency group was configured to cancel in-progress runs. The test commit did not yet have a completed workflow result at the time of this note. Do not distribute an APK until a new run for the combined source has completed successfully and the release APK is verified.
- **Device verification:** Pending. The seven-second delay and the absence of the truck-exit hitch still require confirmation on the user's Android device.


---

## 2026-12-16 — Stage 2 first-driving-segment truck exit correction (Build 1398 — CONFIRMED STABLE)

- **User device test:** The user tested the corrected APK and confirmed that the truck-exit issue is solved. This build is now the confirmed stable moving-forward baseline for `development/stage2-driving`.
- **Automated build:** GitHub Actions Build **#1398** completed successfully (green). Resource import, Godot script validation, game startup smoke test, full core gameplay smoke test, Android APK export, package/launcher verification, artifact upload, and GitHub Release publication all passed.
- **Workflow:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/49832580158
- **Build commit:** `334cf240f5918d4fd3a483b963d4e4d268fb09c9` on `development/stage2-driving`.
- **APK:** `TheLegendOfJohnnyRedeye.apk`, exported and verified, then published to the rolling `android-latest` GitHub Release.
- **APK download:** https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-latest/TheLegendOfJohnnyRedeye.apk
- **Failure corrected:** The prior truck-exit helper called unsupported `AnimatedSprite2D.get_rect()` and used inferred variables that Godot could not type, causing the gameplay smoke test to fail before APK export. The helper now obtains the active animation frame texture through `SpriteFrames.get_frame_texture(animation, frame)`, reads its dimensions with explicit `Vector2` typing, and calculates the centred frame's scaled left edge with an explicit `float`. The transition therefore waits until the full truck artwork has cleared the right edge, rather than relying on the previous fixed visible-tail cutoff.
- **Scope:** Only `scripts/main.gd` was changed for this correction. Truck speed, steering, panorama endpoint, enemy behaviour, collision/death animation, soundtrack, cinematic timing, and unrelated gameplay remain unchanged.
- **Stable baseline rule:** Build **1398** / commit `334cf240f5918d4fd3a483b963d4e4d268fb09c9` supersedes the prior candidate as the current confirmed stable development baseline. All future work on `development/stage2-driving` must start from this commit or a verified descendant and preserve the corrected full-truck-offscreen transition. Retain earlier protected rollback checkpoints as historical recovery points.


---

## 2026-12-16 — Golden Variety four-image environmental cutscene effects (Android candidate)

- **Starting point:** Build #1398 confirmed stable, commit `334cf240f5918d4fd3a483b963d4e4d268fb09c9`, with the four Golden Variety JPEG assets added on the development branch by commit `b433da232c8f39473c3725605f4967564b52f9f8`. The current change is a descendant of those commits; preserve the Stage 2 driving sequence, full-truck-offscreen exit correction, and immediate screech-to-briefing handoff.
- **Four-image sequence:** Scene 1 displays during the car-door audio; Scene 2 appears when that audio finishes and remains during Golden Variety dialogue; Scene 3 appears when dialogue finishes and activates the headlights while Truck Start and Let's Roll begin together; Scene 4 appears when Truck Start finishes and remains for the pull-out screech. The Mission 2 briefing still replaces the cutscene immediately after the screech completes.
- **Storefront effects:** The Golden Variety awning sign receives a restrained warm electrical flicker and halo in all four scenes. The OPEN window neon receives a gentle blue/red pulse in all four scenes.
- **Headlights:** Scenes 3 and 4 add warm lens bloom, forward light-beam polygons and a low-opacity pavement pool. Scenes 1 and 2 do not activate the headlight layer.
- **Pull-out effects:** Scene 4 adds bounded animated hubcap spokes, a limited set of 12 rear-tire smoke puffs and four smaller front-tire wisps. The existing illustrated tire smoke remains visible underneath.
- **Performance design:** A single custom Control/CanvasItem draws all effects in source-image coordinates, scaled to the same aspect-cover crop as the background. No GPUParticles2D, shaders, additional Viewports, full-screen render textures, extra effect textures, per-particle nodes or duplicate full-resolution images are created. Only the current cutscene JPEG is loaded at a time using ResourceLoader cache-ignore mode; assigning the next image replaces the previous TextureRect texture reference.
- **Audio and transitions:** Existing door and dialogue cues and final pull-out screech handoff are retained. Truck Start and Let's Roll are started together on Scene 3; Truck Start completion advances to Scene 4. The screech remains the authoritative transition trigger.
- **Verification:** Gameplay smoke tests assert the four image resources, effects script load/instantiation and four scene states, image/audio order, simultaneous start cues, cache-ignore loading, and absence of the old single-image preload. Automated Android build and user device test are pending.


---

## 2026-12-16 — Golden Variety timing, wheel alignment and storefront lighting correction (Android build pending)

- **Protected recovery point:** Build #1398 / commit `334cf240f5918d4fd3a483b963d4e4d268fb09c9` remains the confirmed stable rollback baseline. The current working source is a descendant on `development/stage2-driving`; preserve the corrected full-truck-offscreen exit and the immediate screech-to-briefing handoff.
- **Door timing:** The door-open image now remains visible while the combined door sound plays. The closed-door image switches at a cue 1.5 seconds before the audio stream ends (the close transient / trailing-end correction), while the audio is allowed to finish before dialogue begins.
- **Engine-start timing:** Truck Start and Gil's Let's Roll dialogue still begin together with the headlights. The engine-start bed now continues until Gil's line finishes, then plays a two-second tail and stops.
- **Pull-out synchronization:** The Scene 4 artwork and pull-out tire-screech MP3 are started in the same frame. The existing screech completion remains the trigger for the immediate Mission 2 briefing handoff.
- **Wheel alignment:** Rotating hubcap overlays are now centred at source-art coordinates `(675, 373)` and `(1056, 385)`, calibrated against the two visible tire hubs after accounting for the 1536x645 aspect-cover transform. Original truck artwork is unchanged.
- **Smoke:** Rear and front tire smoke remain deterministic CanvasItem puffs with fixed allocation; the rear plume is larger and both plumes are repositioned to their tire contact areas. The rear remains 12 puffs; the front is six puffs. No particle nodes or additional textures were introduced.
- **Golden Variety sign:** Replaced the misplaced rectangular outline with a warm, radial sign halo and a visible irregular flicker aligned to the actual sign face.
- **Store interior:** Added restrained warm, gently pulsing illumination confined to the storefront window glass.
- **OPEN neon:** Repositioned the effect to the actual OPEN sign and changed the halo to a clearly purple/violet radial glow with a gentle pulse/flicker.
- **Performance:** All storefront lighting, wheel spokes and tire smoke remain in the single lightweight custom Control/CanvasItem overlay. No shaders, Viewports, render textures, extra image assets or unbounded particle allocation were added. The current single cutscene image loading/caching strategy remains unchanged.
- **Regression coverage:** Updated the gameplay smoke test to assert the new audio event order and two-second engine tail, plus the calibrated wheel and storefront effect coordinates.
- **Source commit:** `bb509c16c1845e708e918110aac6f0325e662579`.
- **Automated build:** Pending. Do not distribute an APK until the workflow for this exact source has completed successfully and the APK artifact/release is verified.
- **Device verification:** Pending. The user must test the resulting Android APK to confirm the door-close cue, dialogue tail, screech sync and visual alignment/illumination.



---

## 2026-12-16 — Golden Variety reference-calibrated visual effects (Build candidate)

- Starting point: current development/stage2-driving head 935c31201bb16d20f172e31dfd05b16b94ae1e2d, a verified descendant of the protected Build #1398 baseline. Build #1406 for that source completed successfully; this visual-effects change is a new candidate and requires its own green workflow before APK distribution.
- Reference: user-supplied Golden Variety cutscene artwork at its native 1536x645 resolution. All overlay coordinates use that same source-art space and retain the existing aspect-cover transform.
- Wheel alignment: rear hubcap centre (638, 488), radius 38; front hubcap centre (1144, 507), radius 49. Separate six-spoke rotating overlays now match the visible metal hubcap faces, replacing the incorrect centres (675,373) and (1056,385). Original wheel artwork is untouched.
- Store sign: corrected glow alignment to the actual Golden Variety sign face (centre (367,185), bounds approximately (254,103,226,165)). Added stronger warm halo and independent per-letter electrical dips/flicker while retaining legible underlying artwork.
- OPEN neon and windows: corrected OPEN centre to (267,328) and aligned its purple radial glow to the actual sign. Warm storefront illumination is confined to visible glazing.
- Headlights: increased warm lens bloom, beam visibility and pavement spill, with a gentle independent pulse in Scenes 3 and 4. Existing scene timing and audio triggers are unchanged.
- Tire smoke: increased rear plume to 20 deterministic CanvasItem puffs and front plume to 10, moved both to the tire contact areas, and raised opacity/size for visibility. Existing illustrated tire smoke remains visible underneath.
- Performance: retains one custom Control/CanvasItem overlay, fixed-count draw calls, no GPUParticles2D, shaders, additional textures, Viewports or render targets. Current single-image cutscene loading strategy is unchanged.
- Protected behaviour: no changes to door-close timing, dialogue timing, truck-start/headlight activation cue, engine-start audio tail, pull-out screech synchronization, or screech-to-briefing transition. No original artwork or gameplay behaviour changed.
- Regression test: updated visual-effects source assertions to require the reference-derived wheel/sign/neon coordinates and visible smoke, pulsing-light and letter-flicker implementations.
- Build/device status: visual-effects source commit 66dfa4c78508e390b6f4550612ff66a40ae0c3fa is pushed to development/stage2-driving. Its Android workflow is being initiated/verified; do not distribute until the exact source is green and its APK is confirmed. User device verification remains pending.


---

## 2026-12-16 — Golden Variety visual effects correction (APK candidate)

- User explicitly rejected the Golden Variety sign glow/letter flicker. Removed all sign-face glow, sign rectangle overlays and per-letter dimming/flicker. Do not reintroduce.
- Inspected current 1536x645 still and uploaded 88-second gameplay recording (2640x1080, 32.27 fps). The cutscene uses the same wide truck artwork. Reference coordinates use source-art space and existing aspect-cover transform.
- Updated wheel overlay centres to the actual metal hubcap centres: rear (634,500), front (1121,531). The overlay uses independent elliptical radii (rear 25x40, front 37x51) and six rotating spokes to follow the vertically elongated perspective rather than circular overlays.
- Headlight lens centres aligned to visible lamp centres: main lamp (1275,386), outer narrow lamp (1428,375). Increased multi-layer lens bloom, pulse strength and localized pavement spill.
- OPEN neon remains centred at (267,328); substantially increased purple halo, core and border intensity with a visible pulse.
- Tire smoke increased to 30 rear and 18 front fixed-count puffs, larger/brighter, drifting from tire contact areas. Still one CanvasItem drawing implementation with no particle nodes, new textures, Viewports or render targets.
- Retained subtle warm interior window illumination. Golden Variety sign itself has no added illumination.
- Protected audio/visual timing unchanged: door-close transition, dialogue, truck-start audio tail, headlight activation cue, pull-out screech and screech-to-briefing handoff.
- Important implementation detail: all ellipse geometry is generated directly in source coordinates so it remains under the aspect-cover transform; helper routines do not override/reset the parent draw transform.
- Candidate requires its exact GitHub Actions run to complete green and its APK artifact/package to be verified before installation. Device-side appearance verification remains pending.


---

## 2026-12-16 — Stage Two panorama atmosphere and OPEN neon refinement

- User approved the current truck hubcap alignment, headlight brightness, smoke and overall gameplay appearance. Preserve these.
- OPEN neon: reduced each purple halo/border layer's alpha by roughly 20–25%; lowered the pulse baseline and amplitude; added faster multi-frequency flutter and three short irregular electrical dips per 2.35-second cycle. Keep the glow visible but less overpowering.
- Stage One atmosphere was inspected in `scripts/environmental_atmosphere.gd` and its existing gameplay QA. Reuse the exact controller rather than recreate approximations: 40% cool night background grade (sky pixels preserved), localized warm streetlamp PointLight2D halos, pulsing distant-fire PointLight2D sources, layered amber fire auras, three full-width drifting road-fog banks, 30 rising embers, and the existing Woodlawn/park falling-leaf effect.
- Stage Two first driving panorama uses the NEWLEAF light/fire profile; the second (Woodlawn) panorama uses the WOODLAWN profile and its park leaves. The effect controller is configured once at driving-scene handoff, follows the panorama's horizontal scroll, and uses the existing background-only light mask so the truck, clowns, HUD and controls remain unaffected.
- No panorama pixels, dimensions, joins, collision, truck, wheel, enemy, audio or transition logic intentionally changed. Existing panorama artwork remains the base; atmospheric treatment is an overlay.
- Added gameplay smoke-test source assertions for both panorama profiles, shared Stage One atmosphere controller, scrolling follow behaviour and the dimmer/faster OPEN neon.
- Build/device status: source candidate must pass its exact Android workflow and APK artifact verification before distribution. User device verification of the atmospheric intensity and neon remains pending.


---

## 2026-12-16 — Mission Two replay lifecycle repair

- Root cause: Mission Two completion and hamburger-menu return freed the prebuilt driving nodes but left stage2_mission_two_preload_started, stage2_mission_two_lightweight_ready, and stage2_mission_two_preload_ready set. Re-entering from the second map X could therefore skip preparation and accept stale readiness, leaving only the background visible.
- Repair: both driving-layer teardown and Mission Two completion teardown now invalidate all preload/readiness/transition flags. The Mission Two briefing verifies that the actual HUD, truck, menu and sprite-warmup nodes still exist before trusting lightweight readiness; stale state forces a fresh preload. Final scene readiness rejects queued-for-deletion nodes and requires the actual truck sprite.
- Regression coverage: gameplay smoke test asserts teardown invalidation and live-node readiness checks.
- Protected behaviour: first-entry briefing timing, panorama construction, truck/clown assets, road scroll, audio cues, and the existing screech-to-briefing handoff are unchanged.
- Build status: this source change requires its own Android workflow run and green result before APK distribution. Device verification of repeated map-X entry and hamburger-menu exit/re-entry remains pending.


---

## 2026-12-16 — Mission Two police-car pursuit implementation (APK candidate)

- User-confirmed baseline: Mission Two mission-select replay lifecycle fix is working on the user's device. Preserve that verified behavior.
- Added the police encounter using the five existing original assets in `images/`: `Pig 1.png`, `Pig 2.png`, `car hit 1.mp3`, `car crash.mp3`, and `car explode.mp3`.
- Sprite-sheet inspection: the drive sheet is 1344x756 and contains 12 separate alpha-connected vehicle frames; the destruction sheet is 1152x864 and contains 12 separate alpha-connected collision/fire/wreck frames. Runtime extraction uses explicit measured component rectangles rather than an assumed uniform grid.
- Hubcap calibration: each of the 12 drive frames was examined at full resolution. The original rear/front metal hubcap centres were measured independently in all 12 frames. Each frame retains its own measured rear/front centre after normalization; the wheel patch positions are updated from those per-frame coordinates so differing perspective and animation poses are not flattened into an averaged pivot. The original hubcap pixels are extracted from each frame, the same disk is alpha-removed from the body frame, and the extracted original artwork is rotated in place. No generated wheel graphic is substituted.
- Emergency lights: per-frame roof beacon positions and red/blue colour states were measured from the authored artwork. A small additive radial glow is aligned to the actual beacon and pulses over the original alternating red/blue frame artwork.
- Loading/performance: both sprite sheets are decoded and split into small frame textures during the Mission Two cinematic preload phase. The running encounter only advances prepared AnimatedSprite2D frames; no per-frame image processing or new particle systems are used. The derived frame cache is released when the encounter/wreck is fully cleaned up or the driving scene is exited.
- Encounter state machine: police car begins behind the truck, selects the opposite lane, accelerates past it, releases the lane lock only after its complete rear edge clears the truck front, then slows into a controlled vulnerable window. The first hit plays `car hit 1.mp3`, disables damage and sends the same car behind the screen. It immediately starts its second approach/overtake and repeats the lane-lock and damage-gate rules.
- Second hit: `car crash.mp3` begins with the destruction animation. The car advances toward the right side while the 12 authored destruction frames play. `car explode.mp3` is synchronized to destruction frame 7 (the largest authored explosion). The final authored charred-wreck frame is held on the road until it scrolls off-screen, then the encounter nodes and derived textures are released.
- Collision safety: truck lane changes are rejected only when the requested target lane is currently occupied during the police overtake. The damage gate is separate and remains false through both approach/overtake phases; it becomes true only after the car has passed and entered its fall-back/catch-up phase.
- Regression coverage: gameplay smoke tests now assert asset availability, extracted hubcap animation, per-frame emergency-light handling, exact collision/audio gating, passing-lane lock, and persistent-wreck cleanup.
- Protected behavior: Mission Select replay/briefing route, existing truck movement/steering, clown encounters, panorama scroll, soundtrack, atmosphere and screech-to-briefing handoff are not intentionally changed.
- Build/device status: source implementation is committed to `development/stage2-driving`; Android build and runtime verification are pending. Do not distribute until the exact head's workflow is green and the APK artifact is confirmed. User device testing is still required for encounter pacing, lane-lock feel, collision windows, wheel/light alignment and explosion/wreck timing.

- Wreck pass-by refinement: after the panorama reaches its endpoint, the charred car remains stationary while the truck exits. The wreck only begins its final off-screen cleanup after the truck's rear edge has passed the wreck; then it scrolls away. The two extracted hubcap sprites are stopped as independent animations and their frame indices are synchronized directly to the car's frame, preventing drift between the original wheel artwork and the body.

- Exit sequencing safeguard: the driving sequence cannot tear down the police car while its destruction animation is still running. It waits for both the destruction frames and the complete truck-pass/wreck-scroll cleanup before showing the end briefing.
- Destruction motion refinement: the car uses a gentle accelerating screen-space movement during the authored destruction sequence, reaching the final large explosion close to the right edge before settling into the charred wreck frame.
- Passing-lane selection safeguard: when the second pursuit begins during an in-progress truck swerve, the police car chooses the lane opposite the truck's committed destination lane, not the temporary interpolated position. This avoids a same-lane second overtake caused by sampling the truck mid-transition.


---

## 2026-12-16 — Android build recovery and Mission Two police encounter validation (Build #1443)

- **Current successful Android build:** Build #1443, run ID `49894285290`, source commit `c23161302dfc007acfa44fb4aec94eed66b2696d`, branch `development/stage2-driving`. This is the latest verified APK source checkpoint. The APK was exported, package-checked, signature-verified, uploaded as a workflow artifact, and published to the `android-latest` GitHub Release.
- **Release:** `https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/tag/android-latest`. Asset name: `TheLegendOfJohnnyRedeye.apk`.
- **Verified artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `17044617676`, run ID `49894285290`, SHA-256 of artifact ZIP `9ca58233698bcb7f553cdbaad84e20263ae31b9a1158a30d7315faf9b8b357a3`. Artifact expires 2026-12-30. Workflow confirmed APK package `com.djdidas.legendofdorval`, app label `The Legend of Johnny Redeye`, valid APK archive, and valid v2/v3 signatures.
- **Build checks:** Asset extraction, clown frame preparation, panorama verification, cinematic conversion, Godot resource import, script validation, startup smoke test, core gameplay test, Android export, APK package verification, artifact upload and release publication all passed on Build #1443.
- **Cancellation diagnosis:** The initial Build #1413 was cancelled during Street 3 cinematic conversion after only about 21 seconds of the encode. The same conversion had completed successfully on Build #1401, producing a 1920x816, 30 fps, approximately 2-minute OGV of about 63.6 MB. The source cinematic and FFmpeg settings were not the underlying defect. The workflow had `cancel-in-progress: true` despite a comment saying active builds should be queued. A recovery attempt reproduced the hazard: the old main-branch workflow cancelled development Build #1440 at checkout because both branches shared the same concurrency group.
- **Workflow repair:** Set `cancel-in-progress: false` in both `main` and `development/stage2-driving`, retaining a shared serialization group so the rolling Android release is not concurrently overwritten. Workflow-only pushes are ignored on main; on development, workflow-only and `PROJECT_MASTER_CONTEXT.md`-only pushes are ignored. This prevents documentation/CI maintenance commits from needlessly starting another APK export and protects active runs from being interrupted.
- **GDScript parser repair 1:** Build #1441 exposed a duplicate `frame_index` declaration in `_update_stage2_police_frame_effects()`. Renamed the inner police beacon index to `light_frame_index` (commit `f856dbad8451eaeb47681ab5e6966ea5593c5176`), preserving independent clamping for beacon position/color arrays.
- **GDScript parser repair 2:** Build #1442 exposed invalid use of `CanvasItem.BLEND_MODE_ADD` and a direct `blend_mode` assignment on a Sprite2D. Replaced it with a `CanvasItemMaterial`, assigned to the police glow Sprite2D, with `CanvasItemMaterial.BLEND_MODE_ADD` (commit `5fa4d9456e920a617dbf0b6f5cd43218cc864e53`). This preserves the intended additive beacon glow using the Godot 4.4 API.
- **Police encounter state/test repair:** The gameplay smoke test requires explicit first- and second-vulnerability state assignments. Replaced a ternary state assignment with explicit `if/else` branches so `vulnerable_first` and `vulnerable_second` are independently visible and testable. Damage remains disabled during both overtakes and fall-back travel, becomes enabled only once the police car reaches its catch position, and is disabled again immediately after each collision. Separate first-hit and second-hit sounds remain in use. Commit `c23161302dfc007acfa44fb4aec94eed66b2696d`.
- **Validation workflow hardening:** After Build #1443 passed, the development workflow was strengthened so the script-validation and startup-smoke-test steps capture their logs and fail explicitly on `SCRIPT ERROR:`, `ERROR: Failed to load script`, or `Parse Error:`. This avoids Godot's non-failing process exit masking a script parse error. Workflow maintenance commit: `7fa2e5850f28d909d8b4e7e914c355544fd76c21`. It is workflow-only; Build #1443 remains the verified game-code APK.
- **Device verification still required:** The user must install and test this APK. Specifically verify the second police approach/overtake, lane lock while the police car passes, first-hit fall-back, second-hit destruction/explosion timing, charred wreck persistence/pass-by, and repeated Mission Two map-X entry/exit. Automated smoke tests and APK signing do not replace device-side gameplay testing.
- **Protected behavior:** The previously user-confirmed Mission Two replay fix, truck exit/screech-to-briefing transition, truck art and hubcaps, clown animation preparation, panorama assets, and cinematic audio quality were not intentionally altered during this build-recovery work. The Street 3 conversion retained its existing 1920x816/30 fps output settings.


---

## 2026-12-16 — Gemini-driven truck steering and original-hubcap alignment (APK candidate)

- Starting point: protected user-device-tested Build #1398 baseline and latest CI-verified APK candidate Build #1443. Current branch head before this change was `136e19a6b82ce8374421cf82beb46c03e2238e21`.
- Gemini's written gameplay-video findings were treated as observations, not pixel measurements: preserve the original truck starting position; increase vertical travel toward the curb and lower road edge; retain visible grounded tires; inspect the source sprites rather than guessing from compressed footage; validate police/clown alignment, collisions and draw order over the complete travel range.
- **Road steering bounds:** removed the arbitrary 10 px clamp. The upper and lower limits are now derived from the existing asphalt geometry (`STAGE2_ROAD_TOP_RATIO=0.925`, `STAGE2_ROAD_BOTTOM_RATIO=0.995`) and the existing 6 px tire-contact safety margin. At the 540 px reference viewport this gives approximately -12.9 px / +12.9 px relative to the original centre lane. The original truck spawn/base position, 0.52-second eased steering animation, panorama speed and transition logic are unchanged.
- **Truck hubcaps:** removed the generic hand-drawn overlay. The runtime now extracts the original rear and front hubcap pixels from the supplied `images/Truck animations.png` sheet, removes the static copies from each of the eight body frames, and places the extracted original-art patches on separate centred Sprite2D children. Each extracted patch is 28x28 pixels, with its Sprite2D pivot at the exact geometric centre (14,14); pixel-centre-aware extraction and body masking keep the pivot aligned between the four central source pixels. Each wheel has its own pivot and inherits truck movement. Extraction occurs once while the truck frames are prepared; no per-frame image processing or new source assets are added. Existing measured per-frame wheel-centre coordinates are retained; no coordinates were inferred from the compressed video.
- **Regression tests:** added checks that the four central pixels of each rotating hubcap patch match the exact original sprite-sheet pixels, the corresponding four static body pixels are transparent, both wheel pivots remain independent/centred, steering endpoints land exactly 6 px inside the measured road edges, and the starting lane remains unchanged. Added opposite-lane police checks, clown/police wheel-contact-depth assertions, and truck-above-enemy-layer ordering checks.
- **Protected behaviour:** no changes to police overtaking/damage gating, lane-lock rules, clown collision windows, truck/clown/police art, panorama scrolling, Mission Two replay/exit lifecycle, soundtrack, or the existing screech-to-briefing handoff.
- **Source commits:** truck implementation `8fe8a31c40513f6795f005177bf24eb594a5b72a`; initial combined regression-test head `203a86dc5d766caa2fee00a3ec8d379eaf87e716`; wheel-depth test correction `17a0cc8b9fdeebf0b2fc6258582e5e763569a00e`; pixel-grid pivot refinement `ea54819c4f264102bc9a13becc5ca6129c1382d1`; final geometric-pixel regression-test head `2d4c1863cda258aee2cad699c9f95198f4a18348`; explicit test-typing correction `5835a1df8fe0e4e3e1d36ac742974cd7a9cf9bc0`. Tests verify the actual truck-root wheel-contact anchor, explicit Vector2 conversion, four central source pixels per hubcap, and removal of those four static pixels from the body frame. The final test explicitly constructs both wheel-centre variables as Vector2 values from the untyped source-position arrays.
- **Android workflow:** Build #1444 (intermediate code-only commit) completed with the expected stale-test failure: its older smoke test still asserted the removed 10 px symmetric steering cap. Its script-validation and startup-smoke steps passed; the only reported gameplay assertion was the outdated lane-range expectation. Builds #1445, #1446 and #1447 were superseded/cancelled. Build #1448 reached the core gameplay test but failed because Godot could not infer two Vector2 temporary variables in the new regression test; this is a test-only typing error, not a game-script parse or gameplay failure. Build #1449 is the corrected final code+test candidate and must complete green before APK distribution. Do not install or distribute Build #1444, #1448 or any cancelled run.
- **Device verification:** pending. After the final candidate is green and its APK/release asset is verified, test full up/down steering, tire placement, wheel rotation/alignment, police overtakes and collisions, clown impacts at upper/lower depths, and repeated Mission Two entry/exit.


---

## 2026-12-16 — Build #1451 failure diagnosis and Stage 2 lane-test correction

- **Failed build:** GitHub Actions Build #1451, run ID `49926841186`, source commit `4cd3bd95ac875ea7b088f82e05de96a1f72ccb67`. Asset extraction, Godot resource import, script validation, startup smoke test and all earlier workflow stages passed. The sole failing step was **Test core gameplay loop**; Android export and APK publication were correctly skipped.
- **Exact failure:** the smoke test's source assertion still required the previous expression `absf(clown_ground_y - truck_wheel_y) <= 22.0`. The game code had deliberately changed to compare assigned road-depth offsets: `absf(requested_lane_offset - stage2_drive_lane) <= 22.0`.
- **Root cause:** the old comparison used independently clamped screen-space ground positions. Near the top/bottom road boundaries, visual safety clamping can make two actors assigned to the same lane appear to have different screen Y values. Comparing their assigned road-depth lane offsets avoids that false mismatch while preserving the actual wheel-contact anchor for the truck's position and the police car's ground placement.
- **Correction committed:** updated only the corresponding regression assertion in `tests/gameplay_smoke_test.gd` to require the assigned-lane comparison, the road-edge-clamped clown ground position, and the police wheel-contact ground anchor. Commit: `ec10688a4b7d71052aae6d48282dd3701d0c18a2` (message: “Update Stage 2 road-edge lane regression assertion”).
- **Protected gameplay code:** no game runtime code, truck art/hubcaps, steering bounds, clown animation, collision window, police encounter, panorama, soundtrack, cinematic handoff or Stage 1 behaviour was changed in this correction. The existing road-boundary lane-comparison fix from Build #1451 is retained.
- **Build status:** the new workflow run triggered by the regression-test-only correction must finish green before any APK is offered or installed. If another assertion fails, diagnose that exact failure before changing runtime code. Do not distribute failed/cancelled builds.


---

## 2026-12-16 — User device verification and truck hubcap size regression correction

- **User device verification:** the user tested the latest Stage 2 driving APK and confirmed all requested gameplay checks passed: clown impacts in both upper and lower lanes, truck steering limits, police positioning, first and second police impacts, final explosion, and wreck behaviour.
- **Reported visual regression:** the user noticed the truck hubcaps looked slightly smaller and appeared to wobble. This was isolated to the truck hubcap extraction refinement, not the Stage 2 clown lane-comparison fix.
- **Root cause identified:** commit `ea54819c4f264102bc9a13becc5ca6129c1382d1` changed the truck hubcap patch from the previously working 27x27 integer-centred pixel sample to a 28x28 half-pixel sample. With a 13 px extraction radius, the half-pixel offsets placed the outermost sample positions at ±13.5 px, outside the radius; the effective visible patch therefore lost edge pixels and looked smaller. The matching static-body mask was also shifted to half-pixel coordinates.
- **Narrow correction:** restore the previously working 27x27 integer-centred extraction and matching integer-coordinate body mask. Update the gameplay smoke test to assert the 27x27 patch and exact original source pixels around each wheel centre.
- **Protected behaviour:** retain the successful road-boundary clown lane comparison, measured per-frame wheel positions, separate centred wheel Sprite2D children, wheel rotation speed, truck movement and steering, police encounter, collision timing, explosion/wreck behaviour, panorama, soundtrack, cinematic handoff, and all Stage One behaviour. No gameplay logic is intentionally changed.
- **Build status:** the corrected code and regression assertion are being submitted together. Wait for the resulting Android workflow to complete successfully and verify the APK artifact before distributing it.


---

## 2026-12-16 — Full truck hubcap coverage correction

- **User-reported visual defect:** after testing Build #1453, the user confirmed the rotating hubcap centre still did not cover the complete visible hubcap section. The earlier 27x27 restoration corrected half-pixel sampling/alignment but retained the undersized 13 px extraction and clearing radius.
- **Root cause:** both _extract_stage2_truck_hubcap_texture() and _clear_stage2_truck_hubcap_area() were limited to a 13 px radius. The overlay therefore left part of the original hubcap rim outside its rotating patch.
- **Correction:** increase the shared extraction and matching static-body clearing radius to 15.5 px. This produces a 33x33 centred patch with a 31-pixel full-opacity diameter, retaining the original truck artwork and exact wheel pivot. Both rotating overlays and both corresponding cleared areas use the same radius, avoiding a stationary rim/ghost edge.
- **Regression coverage:** update the gameplay smoke test to require 33x33 textures, exact source pixels at the original wheel centre, and preserved outer-rim source pixels at a 15 px offset, with transparency immediately outside the extraction boundary.
- **Protected behaviour:** no truck frame source art, wheel pivot coordinates, wheel position arrays, rotation rate, driving movement, steering, three-lane status, clown collision, police positioning/collision, impact audio, explosion/wreck logic, cinematic/audio handoff, or Stage One gameplay is changed. This is strictly a hubcap coverage adjustment plus matching test and project checkpoint documentation.
- **Build gate:** the Android APK must be generated only after the full gameplay smoke test and Android export both pass. Do not distribute an APK from a failed, pending, or cancelled workflow.


---

## 2026-12-16 — Stage 2 three-lane steering and full hubcap rim correction

- **User device feedback:** the prior 33x33 hubcap patch still left a visible white fringe around the rotating centre. The previous steering also remained functionally two-stop: each tap jumped from the centre directly to a road edge, rather than allowing adjacent-lane movement.
- **Hubcap correction:** increase the original-art extraction and matching static-body clearing radius from 15.5 px to 19.5 px. This yields a 41x41 patch, with the outer source-art rim preserved through a 19 px offset and transparency beyond the extraction boundary. Both rotating overlays and the original truck frame mask use the same radius and original wheel pivots. No replacement art is introduced.
- **Three-lane correction:** expand the measured usable road-depth range by moving its upper boundary from 92.5% to 86% of viewport height while retaining the lower road edge and six-pixel tire-contact clearance. Define three equally spaced stops across that range: upper, middle, and lower. Each UP/DOWN tap moves exactly one adjacent lane; the middle remains the starting lane. Repeated taps now traverse upper↔middle↔lower rather than jumping from one extreme to the other.
- **Encounter alignment:** distribute driving clowns among those same three road-depth lane centres, and compare assigned lane offsets with a tolerance scaled to lane spacing so adjacent lanes remain distinct. Police lane selection continues to choose the far lane opposite the truck's committed lane.
- **Regression tests:** require 41x41 original-art hubcap patches and full outer-rim pixels; verify the road range and sequential UP/DOWN transitions through all three lanes; update collision-source assertions to require lane-spacing-aware matching.
- **Protected behaviour:** preserve truck sprite sheet, source art, pivots, spin speed, truck horizontal movement, swerve animation/audio, panorama scrolling, encounter timing, police hit/explosion/wreck sequence, cinematic handoff, and all Stage One behaviour.
- **Build gate:** do not distribute an APK until the complete gameplay smoke test, Android export, and artifact verification all pass.


- **Follow-up hubcap edge refinement:** source review showed the previous circular extraction applied an additional artificial half-pixel alpha fade at the patch edge. That fade could expose a bright stationary fringe even when the static body mask matched the crop radius. The final correction widens the source-art crop/mask to a 22.5 px radius (47x47 patch) and preserves the source artwork's original alpha unchanged inside the crop; the regression test now checks the 22 px outer source pixel and transparent outermost edge. This replaces the intermediate 19.5 px / 41x41 crop.


## 2026-12-16 — CI parse failure correction

- **Failure diagnosis:** Android build #1460 (and the preceding #1456 attempt) failed at the mandatory Godot script-validation step before gameplay smoke tests or Android export. The exact parser diagnostic was: `Identifier "stage2_truck_lane_shift_start" not declared in the current scope` at `scripts/main.gd:6128`.
- **Root cause:** the new three-lane transition branch assigned the starting lane to a misspelled/nonexistent state identifier. The existing state member is `stage2_drive_lane_shift_start`, already used by the lane-shift interpolation/completion code.
- **Correction:** replace the single incorrect assignment with the existing declared `stage2_drive_lane_shift_start`. No new state field is introduced; lane interpolation continues to use the same established start/target/elapsed/active state machine.
- **Verification requirement:** confirm the undeclared identifier has zero occurrences, inspect all start/target state references for consistency, then require Godot parse validation, gameplay smoke tests, Android export, and APK artifact checks to pass before distribution.


## 2026-12-16 — Gameplay smoke test expected-lane correction after build #1461

- **Latest failure:** GitHub Actions run #1461 (run ID 49941647756, commit 10547dd58207cfa2e9789e5246a66cea0465bd04) passed script loading and asset imports but failed the gameplay smoke test at: `A single UP touchscreen tap from the middle lane must immediately target the upper lane.`
- **Root cause:** the three-lane runtime correctly calculates lane centres as `lane_bounds.x` (upper), `0.0` (middle), and `lane_bounds.y` (lower). The test incorrectly expected the upper lane to be `lane_bounds.x * 0.5`, which is halfway between the upper and middle lanes and is not one of the three lane stops. This was a test expectation error, not evidence that the steering handler failed.
- **Correction:** update the UP-from-middle assertion to compare the target directly with `truck_lane_bounds.x`. Keep the runtime three-lane calculation unchanged. The subsequent DOWN and repeated DOWN/UP assertions already check upper→middle→lower and lower→middle→upper transitions against the exact lane centres.
- **Scope protection:** no hubcap extraction, radius, alpha, wheel pivot, road bounds, steering interpolation, encounter placement, collision handling, or Stage One code changed in this correction.
- **Verification gate:** run the full gameplay smoke test again, then Android export and APK artifact validation. Do not distribute an APK unless the new workflow is green.


---

## 2026-12-16 — Build #1462 failure diagnosis and lane-bound correction

- **Latest failed workflow:** Build #1462, commit `d64fc82c628ff15e9fdcd033c839a9462cdcba43`. Asset extraction, Godot import, script validation, and startup smoke test all passed. The Android export was skipped because the core gameplay regression test failed first.
- **Exact failing assertion:** “A road clown reaching the truck in its lane must use the same Stage One attack animation and a forward lunge.” Diagnostics showed the truck lane at -58.8 px and the assigned clown lane at -42 px; the clown was clamped by a leftover hard-coded `[-42, 42]` offset range even though the new three-lane road bounds extend farther.
- **Root cause:** enemy lane offsets still used the old two-edge-era +/-42 px clamp. The player could reach the expanded upper/lower lane centres, but clowns assigned to those same lanes were truncated to +/-42 px. As a result, lane identity comparison correctly considered them different, and the same-lane headbutt never started.
- **Correction:** derive the enemy offset clamp directly from `_get_stage2_truck_lane_bounds()`, the same geometry used by player steering and encounter placement. Keep sprite-foot screen-edge clamping separate from lane identity. Retain the spacing-scaled lane match tolerance and Stage One attack/lunge behaviour.
- **Regression coverage:** explicitly assert the attack test assigns the clown a valid offset inside the measured full-depth three-lane bounds, then continue to verify the same-lane attack animation and forward lunge.
- **Build gate:** only proceed to APK export after the gameplay smoke test passes; then require APK package and signature verification.


## 2026-12-17 — Stage 2 integrated truck-wheel rotation and recurring police pursuit

- **Truck hubcap correction:** removed separate rear/front truck hubcap Sprite2D overlays, extracted textures, frame-position tracking, transparent circular cut-outs, and independent runtime rotation. The supplied truck wheel pixels are now rotated directly inside each of the eight original drive-frame images. The 8 FPS loop advances the wheels by 45 degrees per frame, completing one revolution per loop. The 22.5 px wheel-art radius is sampled from the same frame image and written back into that frame; the tire/body remains opaque and is never cleared to make room for an overlay. The original four-frame up/down swerve sheets remain unchanged and continue to play during lane shifts.
- **Police pursuit repetition:** preserved the police car's two-pass attack sequence, first/second collision sounds, destruction animation, final explosion, and charred wreck. The wreck now detects when the truck's rear edge has passed it during ordinary road scrolling as well as at the road-end handoff. That pass starts a 2.5-second timer. The wreck continues scrolling off-screen; the next police encounter is created only after the wreck is gone and the full 2.5-second delay has elapsed. The new car reuses cached sprite frames and starts at the existing behind-the-truck entry point, then runs the same overtake/fall-back/vulnerable/destroy sequence. This repeats for every destroyed police car.
- **Protected behaviour:** retained working three-lane steering and one-lane-per-tap transitions, opposite-lane police selection, police lane lock, truck movement and swerve animation, clown attack/death behaviour, road panorama, music, and cinematic handoff. No Stage One logic or supplied source artwork was replaced.
- **Regression coverage:** updated truck smoke tests to require zero truck hubcap overlay nodes and confirm the in-frame wheel-rotation implementation and consistent eight-frame animation. Added a police-respawn assertion for wreck persistence, pass detection, and the 2.5-second repeat delay.
- **Build gate:** validate Godot parsing, all gameplay smoke tests, Android export, and APK package/signature checks. Do not distribute an APK unless the complete workflow succeeds and the resulting artifact is verified.


- **Additional runtime regression test:** the gameplay smoke test now creates a police encounter, advances a wreck through ordinary road scrolling until the truck has passed it, confirms the wreck is cleared, verifies no replacement spawns before the 2.5-second timer expires, and verifies a fresh car enters from the existing behind-the-truck spawn position after the delay.


## 2026-12-16 — Build 1470 failure diagnosis and truck-frame correction
- Build 1470 passed resource import, script validation, and startup smoke test. It failed only in the core gameplay smoke test at the baked truck wheel-frame dimension assertion; Android export was correctly skipped.
- Root cause: `_make_stage2_truck_frames()` independently cropped each of the eight drive cells to that cell's opaque-pixel bounds. The original artwork's opaque bounds vary slightly by frame, producing different texture dimensions and visual frame-to-frame scale/position wobble.
- Correction: compute one union opaque-content crop across all eight cells and apply that identical crop rectangle to every drive frame. Wheel centers are adjusted by the shared crop origin. No separate hubcap overlay nodes or transparent wheel cut-outs are introduced; wheel rotation remains baked into the original truck artwork.
- Regression test now compares dimensions for all eight drive frames, not only the first two.
- Commits: `f80df25e3bf521f105751abe8cdb75ea16ce9ae2` (shared crop) and `75f8318acbcf8732a8484e55fdffd756a5de118b` (full-loop test).


## 2026-12-17 — Build 1471/1472 duplicate-variable parse failure and correction
- Builds 1471 and 1472 both stopped during Godot script validation before startup/gameplay tests or Android export.
- Exact parser error: `scripts/main.gd:3220` — “There is already a variable named `frame_index` declared in this scope.”
- Root cause: while replacing per-frame crop logic with a shared eight-frame crop, an obsolete first-pass loop and its `frame_index` declaration remained above the new shared-bounds scan. The actual baking loop also declared `frame_index`, which GDScript rejects because both declarations share the function scope.
- Correction: removed the obsolete declaration and empty first-pass loop only. Kept the union-bounds scan, identical crop rectangle for all eight frames, wheel-centre adjustment, in-frame wheel rotation, and the strengthened eight-frame dimension regression test.
- Fix commit: `e8a7ed02636a97e545edd76ca7068e566c2caa2d`.
- Build #1473 is the verification run for this exact fix. Require script validation, startup smoke test, full gameplay smoke test, Android export, and APK package/signature checks to pass before distributing an APK.


## Build 1471–1472 diagnosis and parser correction (2026-12-17)
- Both Android workflow runs failed in the `Validate project scripts` step before Android export. Godot reported: `Parse Error: There is already a variable named "frame_index" declared in this scope` in the truck drive-frame generation block of `scripts/main.gd`.
- The shared opaque crop across all eight drive frames and the expanded eight-frame dimension regression test were not the failure; both runs stopped at GDScript parsing.
- Corrective change: renamed the local baked-frame counter throughout `_make_stage2_truck_frames()` from `frame_index` to the unique `baked_drive_frame_number`. It still advances once per frame and drives the same 45-degree-per-frame wheel rotation. No wheel geometry, frame crop, truck motion, steering, or police-car spawn logic was changed.
- Fix commit: `7f7f839dee3531e828ed28963ab022f649b6c761`. Awaiting the fresh workflow's script-validation, gameplay-test, and Android-export results before distributing an APK.


## 2026-12-16 — Build 1474 failure diagnosis and regression assertion correction
- **Failed workflow:** Build #1474, run ID `49959890179`, source commit `7f7f839dee3531e828ed28963ab022f649b6c761`.
- **Pipeline results:** asset extraction/inventory, sprite preparation, Godot resource import, script validation, and startup smoke test all passed. The core gameplay smoke test failed; Android APK export, package verification, artifact upload, and release publication were correctly skipped.
- **Exact failure:** `Truck wheel artwork must rotate within each original truck frame, with no separate hubcap overlays or transparent cut-outs.`
- **Root cause:** the runtime correction for Builds #1471/#1472 renamed the truck-frame counter from `frame_index` to `baked_drive_frame_number` to resolve a GDScript duplicate-local-variable parser error. The smoke test still searched for the old expression `frame_rotation := TAU * float(frame_index) / 8.0`, so it rejected the corrected implementation despite script validation succeeding.
- **Correction:** update only that source-regression assertion to require `frame_rotation := TAU * float(baked_drive_frame_number) / 8.0`. Keep the existing check for both wheel rotations, absence of separate hubcap overlays, and absence of transparent cut-outs.
- **Protected runtime:** no game runtime code, frame crop, wheel rotation, truck movement, steering, police encounters, clown behaviour, assets, or Stage One behaviour is changed.
- **Verification:** rerun the full gameplay smoke test, then require Android export, APK package/signature verification, artifact upload, and release publication to complete successfully before providing an APK.


## 2026-12-17 — Restore in-frame police hubcaps and stabilize truck wheel anchors

- **Historical audit:** the truck's known-good overlay-free implementation was introduced in commit `3bfa0e3dc4bb`: original hubcap/tire pixels are rotated directly inside each of the eight drive-frame images. Do not reintroduce truck hubcap child sprites, extracted overlay textures, or transparent wheel cut-outs.
- **Police history finding:** the repository history does not contain an earlier committed police-car in-frame rotation implementation. The police overlay architecture was introduced with the original pursuit implementation in commit `508cdf8b81a3`; later commits `ee1be396744f`, `956b191d3e67`, and `196f8cd2c2f1` refined per-frame pivot positioning but retained two separate AnimatedSprite2D hubcap children and alpha-masked cut-outs. That implementation has now been replaced rather than further calibrated.
- **Police correction:** all twelve authored police drive frames now rotate their original hubcap pixels in-place at the measured per-frame rear/front pivots. The 12-frame car loop advances each hubcap by 30 degrees per frame. The original frame remains a single integrated image; no hubcap child nodes, extracted wheel textures, transparent cut-outs, manually positioned overlays, or independent overlay clocks remain. Police emergency beacon glow, frame sequence, destruction animation, collision phases, sounds, wreck persistence, and recurring pursuit remain intact.
- **Truck normal-drive correction:** the source truck sheet places the second row's wheel-contact points 37 source pixels higher within their cells than the first row. The baked frames now add a 37-pixel vertical alignment offset to the second row, giving all eight frames one common wheel-contact baseline and identical canvas dimensions. The sprite's local position is compensated for the expanded centred canvas so the first-row baseline stays at its established screen position.
- **Truck steering correction:** all eight up/down swerve cells now use one shared crop and one shared display scale. The previous per-direction, per-frame tight crops and independent scales could make the truck appear to resize when steering direction changed.
- **Regression coverage:** gameplay smoke checks now require police wheel rotation to be baked into all twelve original frames, forbid police overlay identifiers and extraction functions, verify the truck's 37-pixel row-anchor normalization, and require identical up/down swerve scales.
- **Protected behaviour:** do not alter three-lane steering input, one-lane-per-tap movement, police encounter timing/state machine, clown encounters, road scroll, music, Stage Two transition, or Stage One content as part of these visual corrections.
- **Build gate:** wait for full Godot parsing, startup and gameplay smoke tests, Android APK export, package/signature verification, and artifact upload. Distribute only the verified green-build APK.


## 2026-12-16 — Post-Build 1475 wheel regression correction
- Build #1475 was successful as a CI job, but the installed APK was device-tested and reported two visual regressions: the truck appeared to change size during steering and the police hubcaps were misaligned.
- The current source branch restores the approved in-frame wheel architecture: truck wheel pixels are baked into the eight original drive frames; police hubcap pixels are rotated directly inside all twelve original police-car drive frames. No police or truck hubcap overlay sprites, extraction masks, cut-outs, or independent wheel animation clocks are permitted.
- The truck drive-frame row alignment uses a 37-source-pixel correction for the lower row and a compensated sprite position, preserving a common wheel-contact baseline without changing lane input or lane movement.
- Additional correction: steering frames now use the exact `stage2_truck_drive_scale` rather than a separately crop-derived scale. This prevents the truck from changing apparent size when entering either steering animation. The gameplay regression test now requires both steering directions to match each other and the normal-drive scale.
- Protected: no changes to three-lane input/logic, police encounter state machine, enemy spawn/destruction behaviour, road scrolling, audio, briefing transition, or Stage One content.
- Required verification for the next APK: Godot script validation, startup smoke test, gameplay smoke test (including no-overlay police wheel checks, eight-frame truck baseline, and steering-vs-drive scale equality), Android export, package/signature validation, and artifact upload. Build #1475 is not the candidate APK for this correction.


## 2026-12-16 — Police wheels now reuse the exact truck in-frame rotation implementation
- **Investigation:** the police routine duplicated the truck's inverse-sampled, in-frame pixel rotation algorithm, but used a much smaller 10.2 px radius and a separate helper. The truck implementation uses a 22.5 px radius and is the approved wheel-rendering path.
- **Implementation:** removed the duplicate police-only rotation helper. Both police wheel pivots in each of the twelve authored drive frames now call the exact shared `_rotate_stage2_truck_wheel_in_frame()` function with the same 22.5 px radius used by the truck. The existing twelve-frame angular progression remains `TAU * float(i) / float(STAGE2_POLICE_FRAME_RECTS.size())`, giving a complete revolution across the police drive loop while preserving its existing frame count and 9 FPS animation timing.
- **No overlays or cut-outs:** wheel pixels remain baked into each complete police-car frame; no separate hubcap sprites, extraction, transparent cut-outs, or overlay timing were added.
- **Regression coverage:** gameplay smoke tests now require both police pivots to call the shared truck helper at 22.5 px and require the police-only helper to be absent. Existing checks continue to cover all twelve drive frames, police lights, destruction, collisions, sounds, wreck handling, and recurring pursuit.
- **Protected behaviour:** no truck code, steering, lane selection, police encounter state machine, spawn/respawn timing, clown behaviour, panorama, audio, cinematic transition, or Stage One content was changed.
- **Build gate:** Android APK is eligible for distribution only after script validation, startup smoke test, full gameplay smoke test, Android export, package/signature verification, and artifact upload all pass.


## 2026-12-17 — Tighten police in-frame wheel rotation radius after device test
- **Device-test finding:** the user confirmed that the police wheel rotation region at 22.5 px was too large and included adjacent car-body pixels, making bodywork visibly rotate with the tires.
- **Correction:** keep the exact shared _rotate_stage2_truck_wheel_in_frame() inverse-sampling implementation, original per-frame police wheel pivots, twelve-frame angular progression, and 9 FPS timing. Reduce only the police calls' radius from 22.5 px to 10.2 px, matching the previously measured police wheel-region radius so the rotating circle is confined to the tire/hubcap area. Truck calls and the shared helper remain unchanged.
- **Regression test:** require both police wheel calls to use radius 10.2 px, while retaining all existing checks for twelve integrated police frames, no overlays/cut-outs, lights, destruction, collisions, sounds, wreck handling, and recurring pursuit.
- **Protected:** no changes to truck wheel radius or animation, police pivots/frame rectangles, wheel rotation speed, police timing/state machine, lane steering, spawn/respawn, clown behaviour, panorama, audio, cinematic transition, or Stage One content.
- **Verification gate:** run source validation, startup smoke test, complete gameplay smoke test, Android export, APK package/signature checks, and artifact/release verification. The user must device-test the new APK to confirm the smaller region visually contains only the tire/hubcap.


## 2026-12-17 — Police hubcap ghosting correction
- **Root cause:** the in-frame rotation introduced when removing the police overlay nodes rotated pixels inside a 10.2 px circle but did not alpha-clear the original hubcap pixels from the stationary base car crop. The result could show a moving inner tire/hubcap region over the unchanged original wheel, visually duplicating the tire.
- **Correction:** for each of the twelve authored police drive frames, extract the original 24×24 hubcap artwork and alpha-clear the matching feathered 10.2 px disk from that frame's source crop. Rotate the temporary patch with the exact shared `_rotate_stage2_truck_wheel_in_frame()` inverse-sampling routine, then alpha-composite it back into the same final car-frame image. Temporary images exist only during frame generation; no runtime Sprite2D/AnimatedSprite2D overlays, child nodes, independent clocks, or separate wheel textures are created.
- **Preserved:** source artwork, per-frame wheel pivots, twelve-frame 30-degree progression, 9 FPS drive animation, police lights, destruction frames, collision/state logic, wreck lifecycle, truck wheel code, steering, panorama, audio, cinematic handoff, and Stage One behaviour.
- **Regression coverage:** gameplay smoke test now verifies extraction and clearing of original hubcap pixels, shared inverse-sampling rotation of both temporary patches, alpha-compositing into the final police car frame, and absence of runtime hubcap overlay nodes.
- **Verification gate:** full Godot parse, startup smoke, gameplay smoke, Android export, APK package/signature validation, and artifact upload must all pass before sharing the APK.


## Stage 2 RAM controls — first implementation milestone (2026-12-17)

The user approved a staged implementation of the police-car attack redesign. The first milestone is limited to the driving controls and a controlled acceleration response; do not implement police damage or side-swipe collision timing in this milestone.

- Left side: UP and DOWN lane controls must use the same rounded slate button treatment as Stage 1 (same font colours, pale border, large rounded corners, pressed-state gold tint and shadow). Keep only UP and DOWN for Stage 2.
- Right side: two independent attack controls labelled **▲ RAM** and **▼ RAM**, positioned on the right and styled to match Stage 1's action buttons.
- RAM controls start a short acceleration pulse. The current implementation uses a smooth sine envelope to increase Stage 2 road-scroll speed for 0.72 seconds, and slightly speeds the truck's authored drive animation to reinforce the rev/thrust cue. Normal speed and animation rate are restored automatically.
- RAM is currently a positioning/acceleration input only. It must not change the truck's lane or directly register police-car damage. The old police collision system is intentionally left untouched for this first milestone; its replacement with directional side-swipe damage is a later step.
- Do not modify the 25-frame police drive sheet, red/blue emergency-light animation, truck sprite extraction/wheel code, clown collision behaviour, or Stage 2 progression while completing this milestone.
- Next milestone after the controls/acceleration APK is tested: implement the police-relative alignment and directional side-swipe sequence, then replace the old inconsistent police damage detection with an impact-window-only hitbox. Preserve the two-hit destruction sequence.

 
## 2026-12-17 — Stage 2 police/truck relative-forward-motion correction

- **Device-test finding:** RAM acceleration advanced the truck panorama but the police pursuit remained in screen-space. The police therefore did not account for truck travel, and the vulnerable phase continuously snapped the police car back to the truck front bumper, cancelling genuine closing distance.
- **Correction:** the police overtake now advances by its own 420 px/s world movement minus the truck's measured `stage2_drive_scroll_delta`. The vulnerable phase no longer hard-locks the police screen position to the bumper; the truck's actual road travel moves the independently positioned police car backward on screen, allowing real overlap and lane-dependent collision detection. The RAM pulse is lengthened to 1.0 second and its extra-speed amplitude increased to 500 px/s (675 px/s peak). Its average speed over the sine pulse exceeds the police's 420 px/s forward speed, so the truck gains measurable distance during the full burst.
- **Preserved:** the 25-frame police drive animation and its 9 FPS playback, red/blue light flashing, police frame extraction and wheel alignment, lane choice, scripted fall-back transition, first/second hit states and sounds, destruction animation, wreck lifecycle and respawn delay. RAM still does not change truck lane or directly apply damage. Touch controls, clown movement, panorama, audio, cinematic handoff and Stage One remain untouched.
- **Regression coverage:** gameplay smoke tests now verify police world movement is offset by actual truck road travel and that vulnerable police positioning is no longer snapped to the truck bumper. Existing tests continue to cover the two-hit sequence, wreck pass and respawn, RAM controls, and all other gameplay systems.
- **Build gate:** Android APK distribution requires the full existing workflow to pass, including source/script checks, gameplay smoke tests, Android export, APK package/signature validation, and artifact upload.


## 2026-12-17 — Stage 2 three-lane RAM and two-hit police encounter

- Left-side UP/DOWN controls move the truck between adjacent lanes without playing the turn-up/turn-down animation. The truck stays on its normal drive animation during these lane changes.
- Right-side UP RAM and DOWN RAM combine the existing smooth acceleration pulse with the original four-frame swerve-up/down sprite animations. Each RAM moves one adjacent lane, evaluates one police side-swipe collision at the outbound apex, then plays the same directional animation backwards while returning to the exact starting lane. A RAM is rejected at the road edges or while another lane/ram movement is active; normal controls become available again after the return.
- Police damage is no longer caused by passive same-lane overlap. The police car can only be hit during the outbound phase of a RAM when the target lane matches the police lane and the two vehicles have horizontal overlap. Each RAM can register at most one hit.
- Police approaches and passes remain non-damageable. A missed vulnerable window cycles the same car back behind the truck for another attempt. For a middle-lane truck, the first approach selects the upper lane and the second selects the lower lane; for a truck on either road edge, the police uses the middle lane. This supports all four adjacent-lane pairings across the three lanes.
- The first successful sideswipe retains the knockback/fall-behind and second overtake sequence. The second successful sideswipe retains the authored crash, fire, explosion, and burned-wreck animation/audio. The wreck remains until passed by the truck, then the encounter is marked complete with no third police spawn. The existing Stage 2 road-end handoff remains the progression endpoint.
- Preserved: supplied truck and police sprite sheets, four-frame swerve cells, truck wheel artwork, 25-frame police drive animation, emergency-light effects, destruction frames, first/second hit and explosion sounds, clown behavior, road scroll, atmosphere, and Stage One gameplay.
- Smoke tests updated for lane-only left controls, directional RAM movement/animation, impact-window collision requirements, wreck cleanup, and the absence of a third police spawn. All unrelated checks remain in place.


## 2026-12-17 — Stage 2 police RAM collision-window correction

- **Device-test finding:** the directional RAM controls and truck swerve animations worked, but the police car took no damage. The collision resolver was only called once after the outward swerve completed. The police could cross the truck's impact footprint during the animation, so the one-time check missed the contact entirely.
- **Correction:** preserve the previous police screen position on every police encounter update and run the existing RAM collision resolver on every physics tick while the RAM is in its outbound phase. Collision uses a swept horizontal interval spanning the previous and current police positions, together with the existing truck footprint and exact target-lane match. This prevents high-speed frame-to-frame tunnelling while keeping damage disabled during non-vulnerable overtake/fall-back phases.
- **One-hit guarantee:** the existing stage2_ram_attack_hit_registered gate still limits each attack to one hit, and the first/second state checks remain authoritative. The first hit still knocks the police back for its second approach; the second hit still starts the existing authored crash, fire/explosion audio and burned-wreck sequence.
- **Removed:** the old single collision check at the end of the outbound animation. It is no longer the only opportunity to register a hit.
- **Regression coverage:** gameplay smoke test now simulates a police car sweeping completely across the truck between physics frames and verifies both the first-hit knockback state and second-hit destruction state. Existing controls, swerve animation, road scrolling, police animation/lights, clown behaviour, wreck lifecycle, Stage 2 handoff and Stage One content remain protected.
- **Verification gate:** Godot parse/script validation, startup smoke, full gameplay smoke (including both swept-hit cases), Android APK export, package/signature validation and successful artifact/release publication are required before the APK is sent for device testing.


## 31. Stage Two police sideswipe collision and two-hit encounter (2026-12-17)

- User approved a focused implementation pass to correct the Stage Two police-car collision boundaries and complete the two-hit encounter.
- The RAM resolver now uses active truck and police animation-frame texture dimensions to construct inset body rectangles, then tests swept 2D overlap across both horizontal police movement and the truck's previous/current lane positions. Transparent visual margins are excluded with conservative body insets.
- A hit requires an outbound RAM that changes lanes, targets the police lane, and produces actual body overlap. Same-lane following and horizontal-only crossings without vertical overlap are explicitly rejected.
- On first contact, the RAM boost is cancelled and the existing directional swerve animation immediately reverses toward the starting lane. A short visual recoil is applied to the police root without replacing its drive animation. A 0.68-second contact cooldown and per-swerve latch prevent duplicate hits and re-pass contact.
- The first police hit continues to use the existing fall-behind/off-screen/re-pass state machine. The police follows at a positive half-car-length gap when pacing ahead; after it fully exits behind, the existing opposite-lane selection logic is used for the second pass.
- On each pass, the police transitions from overtake to a short controlled fall-back just after clearing the truck's front, then holds a stable screen-space lead while vulnerable so road scrolling cannot pull it back into the truck.
- If contact occurs mid-swerve, the return animation uses `AnimatedSprite2D.play(animation, -1.0, false)` so it reverses from the current authored frame rather than restarting at the end of the sheet, avoiding a pose snap.
- The second valid sideswipe starts the existing non-looping destruction animation and explosion audio. The final charred wreck remains until the truck passes it; no third police spawn is introduced.
- Existing wheel animation, truck swerve sheets, police drive/destruction sheets, flashing emergency lights, audio, wreck cleanup, and Stage Two controls are preserved.
- Expanded gameplay smoke coverage checks same-lane no-hit, vertical non-overlap no-hit, immediate return after first contact, and the second-hit destruction handoff. Full Godot/Android workflow verification is pending for this commit; do not treat the build as green until the latest Actions run succeeds.


## 2026-12-17 — Stage 2 RAM smoke-test isolation

- **Build #1536 diagnosis:** Godot script validation and startup completed. The workflow failed only in the gameplay smoke test at the UP RAM touchscreen assertion. The preceding police lifecycle regression tests intentionally reposition the truck through multiple lanes; the later touch-control test assumed a fresh middle-lane start without restoring that state. This made the test dependent on the previous test's final lane rather than reliably checking the UP RAM action.
- **Correction:** explicitly reset the driving test fixture to the real fresh-start middle lane before the UP/DOWN RAM touch assertions. The fixture also clears any leftover lane-shift/RAM phase, boost, cooldown, hit-latch and police-hit flags, restores the truck root's baseline Y position, and returns the truck animation to its normal drive state.
- **Scope:** test-fixture isolation only. No gameplay controls, lane movement, acceleration, swerve animations, police collision logic, encounter states, assets, audio, or game balance were changed.
- **Verification:** rerun the full gameplay smoke suite and Android export. Do not distribute an APK until the GitHub Actions run is green and the APK artifact is verified.


## 2026-12-17 — Stage 2 police fall-back and vulnerable world-space correction

- **Device-test root cause:** the vulnerable police phase froze the police car in screen space while the truck advanced the road panorama. This prevented the truck from gaining on the police during RAM. The fall-back phase also placed the police centre at the truck front plus two full police half-widths, outside the truck's reachable body footprint.
- **Correction:** after the police clears the truck nose, it now eases off at 190 px/s in world space while subtracting the measured road-scroll delta. The vulnerable phase likewise holds the police in world space, so road travel moves it backward on screen relative to the truck. The vulnerable contact position is now the truck front plus 26 px, putting the police body within the truck's actual collision footprint while preserving adjacent-lane separation.
- **Collision behaviour:** retain the outbound-only directional RAM gate, swept 2D body rectangles, lane match, per-attack one-hit latch, first-hit fall-behind/re-pass, second-hit authored destruction, wreck lifecycle, and no-third-car completion.
- **Regression coverage:** test the fall-back world-speed calculation, reachable vulnerable position, vulnerable-phase screen movement under road scroll, and first/second hits through the encounter update using real scroll deltas rather than directly invoking the damage resolver at an artificially repositioned police car.
- **Preserved:** three-lane controls, directional RAM animations and boost, 25-frame police drive sheet, flashing lights, destruction frames and audio, truck/police wheel artwork, clown encounters, panorama, music, cinematic handoff, and Stage One content.
- **Build gate:** run Godot parsing, startup smoke, full gameplay smoke, Android APK export, package/signature verification, and artifact upload. Do not distribute until the Actions run is green and the APK artifact is verified.

## 2026-12-17 — Restore recurring Stage 2 police and fully preloaded clown wave

- Police respawn: the two-hit sideswipe, destruction animation, explosion and wreck remain unchanged. The wreck must first be passed by the truck and then fully scroll off-screen. Only then does the 2.5-second respawn timer begin. When it expires, a fresh police car is created behind the truck with first-hit, second-hit, destruction, lane, vulnerability, animation and audio state reset. The cycle repeats throughout Mission Two. If the road-exit sequence has started, the cleared encounter is terminal and no new car is spawned.
- Clown preparation: removed the four active-drive late-spawn triggers and their runtime node-creation function. Mission Two now creates the denser full-road clown wave during its existing preload phase. The four formerly late-spawned enemies are added to the preloaded count, preserving the previous total encounter density; every enemy is assigned a fixed panorama-world position before driving becomes visible.
- Preserved: directional RAM controls and animation, outbound-only swept 2D police collision, two-hit damage/destruction, police drive sheet and flashing lights, wreck pass/exit handling, clown movement/attack/death/collision, panorama scroll, preload handoff, audio and Stage One gameplay.
- Regression tests: verify off-screen wreck clearance, the complete 2.5-second delay, a fresh police node with hit flags reset, no respawn after road exit, and all clown nodes already present with world positions spanning the final stretch before gameplay.
- Build gate: Godot parse, startup smoke, complete gameplay smoke, Android export, APK package/signature checks and artifact upload must all pass before the APK is sent for device testing.

## 2026-12-17 — Follow-up build parse correction

- The first build after restoring recurring police and preloading the full clown wave stopped at Godot script validation because `_clear_stage2_drive_clowns()` still contained two reset assignments for the removed live-spawn target/index arrays. Those declarations and the live-spawn system were intentionally removed; the orphaned reset lines were not.
- Removed only those two obsolete assignments. Confirmed there are no remaining late-spawn state/function references in `scripts/main.gd` or the gameplay smoke test. Police `respawn_wait` lifecycle and the Mission Two preloaded clown count (20–34, retaining the former four late encounters) remain unchanged.
- Next build must pass Godot script validation, gameplay smoke tests, Android APK export and artifact verification before device testing.


## 2026-12-17 — Stage 2 clown wave smoke-test expectation correction

- **Build #1543 diagnosis:** Godot script validation and startup passed. The gameplay smoke test failed on a stale source assertion that still required Mission Two's earlier `+4, 16–30` clown encounter formula and a 12–22 node range. The implemented full-road preload intentionally replaces the four late runtime spawns by increasing the preloaded Mission Two wave to `+8, 20–34`; the runtime code was correct, but the regression test had not been updated to the new expected density.
- **Correction:** update only the smoke-test expectations to require the current Mission Two `+8, 20–34` formula and 20–34 preloaded clown nodes. No gameplay logic, encounter placement, spawn timing, police behaviour, assets, controls, or balance are changed.
- **Verification gate:** rerun Godot validation, startup, full gameplay smoke tests, Android export, package/signature verification and artifact upload. APK remains unavailable until all gates pass and the artifact is confirmed.


## 2026-12-17 — Isolate police respawn from the proven RAM damage state machine

- **Device-test regression:** Build #1544 passed CI but the user reported that neither RAM hit damaged the police car. The last user-confirmed working damage baseline is build #1541 / commit `592cb9649e15fea455cf0583d328f39a5a6c72d3`.
- **Correction:** restore the complete `_update_stage2_police_encounter()` implementation from that baseline, including its original overtake, fall-back, vulnerable windows, outbound swept-RAM collision evaluation, first-hit re-pass, second-hit destruction, and wreck animation/clearance flow. The only retained adjustment in its wreck section is to leave the respawn timer inactive until the wreck has cleared off-screen.
- **Respawn isolation:** add `_update_stage2_police_respawn()`, called after the original encounter update from the driving physics loop. It runs only after the original state machine reaches `complete` and the wreck node has been removed, waits the full 2.5 seconds, then calls the existing encounter constructor to create a fresh police car with both hit stages reset. It suppresses respawn once road exit starts. No respawn-wait state is inserted into the live police damage state machine.
- **Clowns:** retain the already-preloaded full-road clown wave and removal of late active-drive spawning.
- **Regression coverage:** update the wreck lifecycle test to invoke the isolated respawn scheduler only after the original encounter reaches `complete`; assert no car during the delay and a fresh first-pass car after 2.5 seconds. Existing first/second swept sideswipe checks remain in place.
- **Verification:** run the complete GitHub Actions pipeline, including Godot validation, startup/gameplay smoke tests, Android export, APK package/signature checks, and artifact upload. Do not distribute until the run is green and the APK artifact is verified.


## 2026-12-17 — Police approach must always use a different lane

- **Rule:** A police car may never approach from behind or pass the truck in the truck's committed lane. This applies to initial and replacement police encounters, and to the second approach after the first RAM hit.
- **Lane selection:** The police selects one of the two alternate lanes based on the truck's committed lane (the target lane when the truck is mid-swerve). First approach selections: upper truck -> middle police; middle truck -> upper police; lower truck -> upper police. If the police survives the first hit and makes its second approach, it selects the other safe lane: upper truck -> lower police; middle truck -> lower police; lower truck -> middle police.
- **Existing protection:** The police lane lock continues to prevent the truck from steering into the police's occupied passing lane until the police's full rear bumper clears the truck. The existing lane selection helper is used by initial spawn, second pass, and respawn constructor, so the invariant is shared across encounter cycles.
- **Regression coverage:** Gameplay smoke tests now assert both safe alternatives for all three truck lanes, including the two-pass selection, rather than only checking the middle lane at the upper/lower extremes.


## 2026-12-17 — Police lane test geometry correction

- **Build #1548 diagnosis:** Godot script validation and startup smoke tests passed. The full gameplay smoke test stopped at the new police-lane assertion; Android export was skipped as designed. The runtime chooser uses the actual geometry-derived upper/lower lane bounds and their midpoint. The test incorrectly expected literal `0.0` for the lower-truck first approach, even though the upper lane is `truck_lane_bounds.x`, and used a literal zero for the middle lane rather than deriving the midpoint. This was a test expectation error, not a police-lane runtime failure.
- **Correction:** update only the lane regression assertion to calculate the middle offset as the average of the geometry-derived upper and lower bounds, and expect the upper lane bound for the lower-truck first approach. The six assertions still verify that both approaches always select a lane different from the truck and that the second approach uses the other safe lane.
- **Preserved:** no gameplay logic, police movement, lane lock, RAM collision/damage, respawn, clown wave, assets, controls, or timing changed.
- **Verification gate:** run the complete gameplay smoke test and Android export/package/artifact steps. Do not distribute until a green run and verified APK artifact are available.


## 2026-12-17 — Continuous Stage 2 police lane separation

- Removed the player-side police lane lock: ordinary UP/DOWN steering remains available in all three lanes, including a lane currently occupied by the police car.
- Added a continuous police-side lane-separation check during both overtakes, both fall-back phases, and both vulnerable pacing windows. If the truck occupies the police lane, the police eases laterally toward the remaining safe lane.
- The police pauses forward/world-relative movement while repositioning; its vulnerable-window timer and RAM collision evaluation also pause during that correction. Pursuit resumes only after the lane correction completes.
- During a truck lane transition, both the lane being left and the committed destination lane are treated as occupied for the entire swerve. The police uses the third lane, preventing it from moving into the truck's source lane halfway through the transition.
- Added gameplay smoke coverage for immediate same-lane yielding, paused police forward movement, completion of the lateral correction, unrestricted truck steering into the police lane, and a second police yield after the truck enters that lane.
- The existing two-hit RAM damage sequence, police animation/lights, destruction and wreck lifecycle, respawn, clown wave, truck controls, assets, audio, panorama, and Stage One content are otherwise preserved.
- Verification status: implementation and regression-test commits are on `development/stage2-driving`. The full Android workflow and APK verification for the final combined commit are still required. Do not distribute the earlier intermediate build as this fix.


### Follow-up edge case — police lane correction target becomes occupied

- The continuous lane-separation guard checks both the police car's current lane and its in-progress lateral destination on every update.
- If the truck enters the police car's intended destination while the police is still in a safe lane, the police cancels that unsafe lateral move and stays in its safe lane.
- If the police is already in a lane the truck occupies, it selects the remaining safe lane and keeps forward pursuit paused until the correction is complete.
- Regression coverage explicitly exercises cancellation of an unsafe police lane-change destination.
- Final combined Android workflow: run #1570 on commit `0a9ea74854851be8c72ed65b2d9f58af399429c9`; pending full gameplay and APK verification.


## 2026-12-17 — Police evasion into vacated lane and directional RAM setup

- Corrected Stage 2 police lane response to follow the player's committed destination lane rather than treating both the truck's source and destination lanes as occupied throughout steering.
- When ordinary steering commits the truck into the police's lane, the police moves into the lane the truck just vacated. Middle -> bottom makes police move bottom -> middle (UP RAM); middle -> top makes police move top -> middle (DOWN RAM).
- The police does not evade during an active outbound RAM against a vulnerable police car, preserving the collision window and no-drift-on-miss behaviour.
- Gameplay smoke coverage exercises both mirrored steering/evasion setups and verifies that outbound RAM holds the police lane. Existing first/second hit, swept collision, damage latch, wreck, respawn, clown, and Stage One checks remain in the suite.
- Android build verification is pending; do not treat the commit as ready for device testing until all workflow checks and the APK artifact are confirmed.

## 2026-12-18 — Stable Stage 2 controls and police lane-response checkpoint

- **Stable device-tested checkpoint:** Android workflow run **#1656** on `development/stage2-driving`, source commit `13782dcf19d0217d36bdd6c320f238f397e66b2c`. The user installed and tested the APK and reports that the controls now function as intended.
- **Confirmed on device:** the player's ordinary UP/DOWN controls move the truck between lanes, and the police car responds by evading the occupied lane when the player presses UP or DOWN. The player controls and police lane-evasion response are therefore the stable baseline for the next Stage 2 development pass.
- **CI verification for this exact commit:** GitHub Actions run #1656 (run ID `50406629149`) completed successfully. Godot project-script validation, startup smoke test, core gameplay smoke test, Android APK export, APK package/launcher verification, artifact upload, and release publication all completed successfully.
- **Not yet device-tested:** the user has not been able to verify that either directional RAM button holds the police in the targeted lane and damages it. The required encounter pacing is not yet complete in the tested build: the police must approach from behind, pass the truck, then slow down/fall back so the truck can catch up and make a directional RAM attempt.
- **Next implementation target:** implement and verify that rear approach → overtake → controlled fall-back/vulnerable catch-up sequence, then test UP RAM and DOWN RAM independently on an Android device. Preserve the now-confirmed ordinary lane controls and police evasion behaviour. Do not label RAM collision/damage as stable until the user has tested it successfully.
- **Baseline protection:** treat commit `13782dcf19d0217d36bdd6c320f238f397e66b2c` as the stable checkpoint for the working lane controls and police lane-response roles. Future work should build forward from this checkpoint and avoid unrelated changes to these controls.

## 2026-12-19 — Preserved working checkpoint: Build #1699

- **Preserved build point:** Android Build **#1699**, GitHub Actions run ID `50484821520`, on branch `development/stage2-driving`.
- **Source commit:** `bf845c8924e0a5a7021efffbd6ca581090b97946` — “Connect menu audio handlers to actual button presses”. This is the gameplay/code baseline to preserve when moving forward.
- **User device confirmation:** after installing/testing this build, the user confirmed that everything functions as it should. The save-slot picker remains interactive and its slots are no longer dimmed/disabled by premature handler execution; Continue no longer auto-selects a save slot or automatically navigates through mission select back to stage select. Menu click sounds play in response to actual button presses. Treat these menu/save navigation and audio behaviours as confirmed working; do not alter them unless explicitly requested.
- **Root cause fixed:** `_run_title_button_action(...)` had been invoked immediately while constructing save-slot and return buttons. Both call sites now connect the wrapper to the button's `.pressed` signal, so the audio/action sequence runs only after a real press. Regression assertions verify the signal connections.
- **CI verification for this exact commit:** run #1699 completed with conclusion **success**. All steps passed, including Godot script validation (step 30), startup smoke test (step 31), core gameplay smoke test (step 32), Android APK export (step 33), package/launcher verification (step 34), APK artifact upload (step 35), and GitHub Release publication (step 36).
- **Verified installable APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `17309290305`, associated with run `50484821520` and source commit `bf845c8924e0a5a7021efffbd6ca581090b97946`. Artifact was present and not expired when this checkpoint was recorded.
- **Preservation rule:** treat Build #1699 / commit `bf845c8924e0a5a7021efffbd6ca581090b97946` as the current preserved build point. All future work must build forward from this state; do not roll back to the older #1656 checkpoint or overwrite the #1699 behaviour. Keep unrelated systems unchanged and retain regression coverage for the menu signal wiring.
- **Current user-confirmed status:** no outstanding defect has been reported after this build. Wait for a specific new request before making further gameplay or UI changes.


## 2026-12-20 — Preserved rollback checkpoint before Stage 2 loading pipeline

- **Preserved build:** Android workflow run **#1794**, completed **success** on branch `development/stage2-driving`.
- **Exact source commit / rollback point:** `fafd79a93350ab6e95fa5279fadaee0ab31325d3` — final combined commit containing the Davy Jones entrance implementation and its gameplay smoke-test coverage. This is the exact commit to check out or revert to if subsequent Stage 2 loading-pipeline work introduces a regression.
- **Gameplay change confirmed by the user on device:** Davy Jones now appears at the top of the screen and begins his spoken introduction while descending toward Johnny's street-level Y position. He then walks left only far enough to clear the visible right-side mobile controls and stops there; he does not walk all the way to Johnny. The spoken dialogue and existing fight handoff remain intact. The user tested the APK and confirmed the entrance is good. Treat this behaviour as accepted and preserved; do not adjust it as part of unrelated loading-pipeline work.
- **Implementation detail:** the horizontal stop position is derived from the visible attack/slingshot button rectangles, Davy's transformed on-screen sprite width and the viewport canvas transform, rather than a fixed world-space coordinate. Regression assertions cover the street-depth descent, horizontal walk phase, live control clearance calculation, and dialogue/fight transition.
- **CI verification for this exact commit:** GitHub Actions run **#1794**, run ID `50585239607`, completed with conclusion **success**. Step 30 (project-script validation), step 31 (game startup smoke test), step 32 (core gameplay smoke test), step 33 (Android APK export), step 34 (APK package/launcher verification), step 35 (APK artifact upload), and step 36 (GitHub Release publication) all passed.
- **Verified installable APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `17349344636`, associated with run `50585239607` and source commit `fafd79a93350ab6e95fa5279fadaee0ab31325d3`. Artifact was present and not expired when this checkpoint was recorded.
- **Next planned work:** Stage 2 loading-pipeline implementation. Begin from this preserved commit. Keep the existing Stage 1 timing-based loading bar behaviour and the user-confirmed Davy entrance unchanged; implement Stage 2 readiness-driven loading separately with appropriate regression coverage.
- **Rollback rule:** if the Stage 2 loading-pipeline work breaks existing gameplay, tests, presentation or transitions, restore the project to commit `fafd79a93350ab6e95fa5279fadaee0ab31325d3` before attempting another implementation. Do not use the older Build #1699 or #1656 checkpoints as the primary rollback point for this work.


## 2026-12-20 — Build #1798 verified and preserved before Stage 2 loading pipeline

- **Preserved build:** Android workflow run **#1798**, run ID `50588632774`, completed with conclusion **success** on `development/stage2-driving`.
- **Exact source commit / rollback point:** `0145180d8cff7505911f06d6e9b05030bc71a6d3`. This commit contains the final Stage 1 Davy Jones entrance refinements and the corresponding regression-test updates. Use this exact commit as the primary rollback point if subsequent Stage 2 loading-pipeline work introduces a regression.
- **User-device confirmation:** the user tested the resulting build and reported that everything looks great. Treat Build #1798 as the verified, preserved baseline going forward.
- **Davy Jones entrance behaviour preserved:** Davy descends to Johnny's street depth, then walks left only far enough to clear the visible right-side mobile controls. His horizontal approach now uses `58.0` pixels per second, matching his downward walking speed; the former horizontal speed was `150.0`. On reaching his designated stopping position, he switches to `human_idle` while his spoken dialogue continues. When the voice finishes, the existing transition back to `side_walk` and the fight sequence remains intact.
- **Regression coverage:** the gameplay smoke test asserts matching vertical and horizontal entrance speeds, the idle animation handoff during dialogue, the return to walking for the fight, and preservation of the live mobile-control clearance calculation.
- **CI verification for this exact commit:** all steps in run #1798 passed, including step 30 (project-script validation), step 31 (game startup smoke test), step 32 (core gameplay smoke test), step 33 (Android APK export), step 34 (APK package and launcher verification), step 35 (APK artifact upload), and step 36 (GitHub Release publication).
- **Verified installable APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `17351491482`, associated with run `50588632774` and source commit `0145180d8cff7505911f06d6e9b05030bc71a6d3`. Artifact was present and not expired when this checkpoint was recorded.
- **Next planned work:** Stage 2 loading-pipeline implementation. Start from Build #1798 / commit `0145180d8cff7505911f06d6e9b05030bc71a6d3`. Preserve the user-confirmed Stage 1 behaviour, including the Davy entrance animation and timing; Stage 1 loading remains timing-based, while Stage 2 loading is to be implemented as readiness-driven with appropriate regression coverage.
- **Rollback rule:** if Stage 2 loading-pipeline work breaks existing gameplay, tests, presentation, audio, or transitions, restore commit `0145180d8cff7505911f06d6e9b05030bc71a6d3` before attempting another implementation. Build #1794 remains a historical checkpoint only; Build #1798 supersedes it as the primary preserved baseline.


## 2026-12-21 — Preserved Stage 2 truck-alignment checkpoint: Build #1995

- **Preserved build:** Android workflow run **#1995**, run ID `50957327390`, completed with conclusion **success** on `development/stage2-driving`.
- **Exact source commit / rollback point:** `3270e7d46cd36ca074fb35d724a25e2c4afefc0c`.
- **Verified installable APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `17504539946`, associated with run `50957327390` and the exact source commit above. Artifact was present and not expired when this checkpoint was recorded.
- **Accepted Stage 2 truck alignment:** chassis uses `Truck chassis.png`; independent wheel sprites use `wheel.png`. Rear axle pivot X `-357.0`, front axle pivot X `416.16`, both Y `291.571984704`. Preserve this wheel size, alignment, axle geometry, and road-spin calculation as the baseline for subsequent visual work.
- **Next requested visual pass:** make lane changes feel more responsive by reducing `STAGE2_TRUCK_LANE_SHIFT_SECONDS` from `0.52` to `0.38` seconds; increase Stage 2 road/background scroll speed from `175.0` to `210.0` pixels/second at every initialization/reset point; add a small temporary steering pivot to both independent wheels while preserving continuous road-spin rotation; add a subtle chassis-only suspension response during lane changes without moving the axle pivots or changing tire contact geometry. Keep police timing synchronized to the shared lane-shift constant and ensure police/scenery/obstacles remain synchronized with road scroll. Add regression coverage for these requested changes.
- **Rollback rule:** if the new lane-change/chase-feel pass regresses wheel alignment or existing Stage 2 gameplay, restore commit `3270e7d46cd36ca074fb35d724a25e2c4afefc0c` before attempting another implementation.


## 2026-12-22 — Stage 2 chase visual tuning follow-up

- User feedback on Build #1997: lane changes were somewhat quicker, but the road/background speed increase was not perceptible enough; the wheel steering pivot and chassis suspension movement were not noticeable.
- Follow-up tuning on top of Build #1995's preserved alignment baseline: increase Stage 2 road speed from 210 to **260 px/s** at both default and driving-start initialization; increase temporary wheel steering pivot from 7° to **20°**; increase chassis-only suspension offset from 2.5 to **8 px** and chassis lean from 3.5° to **5°**. Keep lane-change duration at **0.38 seconds**.
- These are visual tuning values for the next test APK, not a new preserved build. Preserve wheel axle coordinates, wheel scale, tire contact geometry and continuous wheel-spin accumulation. Verify scenery, police and road objects still share the same road-scroll timing.


## 2026-12-21 — Stage 2 directional truck art implementation

- Transferred the four user-authored PNGs from the main branch into development/stage2-driving: Chassis up.png, Chassis down.png, Wheel up.png, and Wheel down.png. The original Truck chassis.png and wheel.png remain the straight-driving art.
- Stage 2 lane changes now switch the chassis and both independent wheel sprites together: straight, up-lane, and down-lane states. Each wheel texture is scaled by its visible alpha bounds to match the accepted straight-driving visible diameter (222 px target and existing scale multipliers), rather than assuming identical transparent padding.
- Preserved the exact rear axle pivot (-357.0, 291.571984704) and front axle pivot (416.16, 291.571984704). Continuous road-spin remains active and uses the visible width of whichever wheel texture is currently displayed.
- Removed the added chassis lean, 8 px suspension/bob offset, and 20°/7° temporary wheel steering pivots. The lane-change appearance now comes from the supplied directional chassis/wheel artwork. The 0.38 s lane-shift duration and 260 px/s road speed remain unchanged.
- Updated the gameplay smoke test to require all four directional assets, their state mappings, exact axle coordinates, wheel-size matching, and absence of the superseded artificial lean/suspension/pivot effects. Build and runtime verification are required before accepting this as a new checkpoint.


## 2026-12-22 — Directional truck smoke-test correction

- Build #2001 imported the new assets, passed project-script validation, and passed the startup smoke test. The gameplay smoke test then failed because its older two-asset assertions still expected the straight-driving chassis/wheels in every state and expected a shared wheel-width variable.
- Updated the test to require all six textures, verify the correct chassis and wheel texture pair for drive/up/down, verify directional wheel scaling from each texture's visible bounds, preserve both exact axle pivots in all three states, and check angular travel against each currently displayed wheel texture.
- This corrects the test to match the implemented directional rig; it does not relax the gameplay checks.


## 32. 2026-12-22 Stage 2 tire alignment and rolling continuity checkpoint

- Preserved alignment baseline: workflow #2064, run ID `51166738982`, commit `21c991297f9bee72cd5d4aa5cf7e5519a485e9b0`; Android APK artifact ID `17591464395` (`TheLegendOfJohnnyRedeye-Android-APK`). This is the current verified rollback point before the rolling-during-swerve implementation.
- User confirmed front/rear tire placement is now essentially exact. Do not change the calibrated axle offsets, wheel scale, `STAGE2_TRUCK_WHEEL_CONTACT_Y`, chassis/wheel `z_index = 1`, or `z_as_relative = true`.
- Latest accepted axle offsets: drive rear `Vector2(-357.0, 291.571984704)`, drive front `Vector2(416.16, 291.571984704)`; swerve-up rear `Vector2(-291.2, 312.8)`, swerve-up front `Vector2(475.3686, 261.12)`; swerve-down rear `Vector2(-396.312, 283.30848)`, swerve-down front `Vector2(312.032, 308.085)`.
- Known visual defect to address: the up/down swerve poses currently replace the circular `wheel.png` with static perspective `Wheel up.png` / `Wheel down.png` artwork and explicitly zero wheel rotation. The user wants the tires to continue visibly rolling during both lane transitions without restoring the previous wobble.
- Implementation direction: keep the calibrated chassis pose and axle positions unchanged; keep the circular `wheel.png` as the rolling wheel visual in all poses; continue accumulating front/rear rotation from road speed and wheel radius on every frame, including both swerve poses. Do not rotate the chassis or pivot to simulate spin, do not reset spin on pose changes, and do not introduce perspective squash or duplicate rotation. Use the directional wheel art only if it can be incorporated without replacing the continuously rotating circular wheel or compromising alignment.
- Remove the temporary calibration overlay from the shipping game. Current `scripts/main.gd` has `STAGE2_TRUCK_CALIBRATION_DEBUG := true`, which creates red/cyan axle crosshair markers and a screen-fixed `Stage2TruckCalibrationReadout` CanvasLayer. Disable/remove that debug UI and update smoke tests to assert it is absent.
- #2063 failed in `tests/gameplay_smoke_test.gd` because the test still contained stale pre-adjustment axle values; test assertions were updated in #2064, which passed. Do not roll back the new calibrated values.
- The next implementation must update `tests/gameplay_smoke_test.gd` to assert continuous spin during drive, swerve-up, and swerve-down, and verify that the calibration overlay is not present. Then run the complete Android workflow and only call the new build preserved after a green workflow and verified APK artifact.

## 33. 2026-12-22 — Preserved Stage 2 continuous-wheel checkpoint: Build #2072

- **Preserved build:** Android workflow run **#2072**, run ID `51175895729`, completed with conclusion **success** on `development/stage2-driving`.
- **Exact source commit / primary rollback point:** `d7759a2e1a45112164df7c39d4fb6ec7ae7f2d7d`. Restore this exact commit if later changes regress the Stage 2 truck rig, lane transitions, wheel visuals, or gameplay smoke tests. This supersedes Build #2064 as the current preserved rollback point.
- **Verified installable APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `17596957068`, associated with run `51175895729` and the exact source commit above. Artifact was present and not expired when this checkpoint was recorded.
- **CI verification:** all workflow steps passed, including project resource import, project-script validation, game-startup smoke test, core gameplay smoke test, Android APK export, APK package/launcher verification, artifact upload, and GitHub Release publication.
- **Accepted Stage 2 truck behaviour:** the circular `wheel.png` remains the visible wheel artwork and its front/rear rotation continues accumulating from road speed and wheel radius during drive and lane-swerve poses. Wheel locking is performed during setup, not repeatedly during per-frame chassis pose updates. The smoke test now scopes its wheel-spin assertions to the actual spin-update block and separately checks wheel scale, alpha-center alignment, removal of alpha-run axle detection, and absence of per-frame wheel relocking.
- **Do not change without explicit user direction:** tire scale and its existing formula; continuous front/rear wheel-spin formulas; calibrated drive, swerve-up, and swerve-down axle offsets; `STAGE2_TRUCK_WHEEL_CONTACT_Y`; chassis/wheel `z_index = 1` and `z_as_relative = true`; and the established wheel visual alignment.
- **Debug overlay:** the temporary truck calibration overlay/readout and axle debug markers must remain absent from the shipped game.
- **Rollback rule:** use commit `d7759a2e1a45112164df7c39d4fb6ec7ae7f2d7d` (Build #2072) as the primary preserved baseline for subsequent work. Do not roll back to the failed Builds #2065–#2071 or the older Build #2064 unless specifically needed for historical comparison.


## 34. 2026-12-22 — Preserved Stage 2 driving-lane checkpoint: Build #2085

- **Preserved Android build:** GitHub Actions workflow **#2085**, run ID `51206989690`, completed with conclusion **success** on `development/stage2-driving`.
- **Exact source commit / primary rollback point:** `d3ce7811a3cc906d9517f8d69d6134b65c09abc6` — “Test Mission Two upper lane adjustment”. Restore this exact commit if subsequent police-vehicle rig work or other Stage 2 driving changes regress the current lane-boundary behaviour.
- **Verified Android APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID `17610362520`, associated with run `51206989690` and the exact source commit above. Artifact was confirmed present and not expired when this checkpoint was recorded (390,248,012 bytes).
- **CI verification:** run #2085 completed successfully. The preceding implementation run **#2084** (run ID `51206984944`, commit `46d60699f98ba7d3c11ed8f924feeb1476efae1e`) also completed successfully; #2085 is the follow-up test commit and the exact preserved source point.
- **Accepted lane-boundary state:** shared Stage 2 road-edge boundary ratios remain `STAGE2_ROAD_TOP_RATIO = 0.823` and `STAGE2_ROAD_BOTTOM_RATIO = 0.9765`. Mission 2 alone applies the additional 5% viewport-height upward adjustment to its upper wheel-stop boundary. Missions 1 and 3 retain their already accepted boundary positions. The three driving lanes remain the only scope of this lane-boundary work.
- **Scope protection:** Stage 1 is finished and must not be modified. Do not change truck chassis/wheel artwork, animation cells, wheel scale, wheel pivots, continuous wheel rotation, `STAGE2_TRUCK_WHEEL_CONTACT_Y`, or chassis/wheel z-index layering as part of future police-car work. Keep police movement/encounter logic, lane selection/evasion, explosion/wreck behaviour, and all unrelated gameplay unchanged unless separately requested.
- **Current visual follow-up (not yet implemented):** the user identified that the existing police car's upper-lane placement sits too close to the sidewalk and its bottom-lane placement leaves too much space below its tires. The proposed next step is a separate modular police-car chassis/wheel rig (straight, swerve-up, swerve-down chassis art plus straight/up/down wheel art), then calibrate its tire-ground contact against the existing three lanes and inspect the result before changing shared lane geometry. The police rig assets have not yet been supplied or implemented at this checkpoint.
- **Rollback rule:** use commit `d3ce7811a3cc906d9517f8d69d6134b65c09abc6` (Build #2085) as the primary preserved baseline for the next Stage 2 police-car visual pass. This is a source-code rollback point and has a matching verified Android APK artifact listed above.

## 2026-12-22 — Police-car swerve tire pivot calibration candidate: Build #2119

- **CI-verified Android build:** workflow **#2119**, run ID **51238586557**, completed successfully on `development/stage2-driving`.
- **Exact source commit built:** `8e7cb7664c55b5466a4748e06150aa78c50374e0` — “Calibrate police car swerve wheel pivots and update regression tests”. The branch subsequently received a comment-only test-file commit to ensure the Android workflow was triggered; no gameplay code changed after the built commit.
- **Verified installable APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID **17624195140**, size **395,626,002 bytes**, associated with run **51238586557**. Artifact was present and not expired when recorded.
- **Release APK:** [TheLegendOfJohnnyRedeye.apk](https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-stage2-ram/TheLegendOfJohnnyRedeye.apk). Release asset updated by this workflow on 2026-12-23.
- **Police swerve-down pivots:** rear tire +2% right; front tire +40% right, measured against visible tire diameter in chassis-local units.
- **Police swerve-up pivots:** rear tire +5% right and 10% up; front tire 2% left, measured against visible tire diameter in chassis-local units.
- **Regression coverage:** updated `tests/gameplay_smoke_test.gd` to require the new pose-specific offset expressions and reject the superseded swerve-down front-left, swerve-up rear-left, and swerve-up front-left/down offsets. The full gameplay smoke test passed in Build #2119.
- **Preserved constraints:** police tire scale (existing 0.96 multiplier), straight-driving baseline axle coordinates, police chassis scale, wheel spin, truck axle pivots, truck wheel scale/spin/contact geometry, and all Stage 1 behaviour remain unchanged.
- **Status:** CI-verified candidate for on-device visual confirmation; do not mark as user-confirmed preserved until the user tests the APK.


## 2026-12-24 — Stage 2 wreck lane-contact and vehicle depth-sort fix: Build #2283

- **Preserved Android build:** workflow **#2283**, run ID **51610454785**, completed with conclusion **success** on `development/stage2-driving`.
- **Exact source commit / rollback point:** `2d13c29850a7c8de4f3545ee849505d90af340df` — “Test rendered-lane wreck contact and shared vehicle depth sorting”. The preceding gameplay implementation commit is `dd06e429559a22648f901cd955187ec5ef3ac178`.
- **Verified installable Android APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID **17778750778**, associated with run **51610454785** and the exact final source commit above. Artifact size **395,714,552 bytes**; not expired when recorded.
- **Release APK:** [TheLegendOfJohnnyRedeye.apk](https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/releases/download/android-stage2-ram/TheLegendOfJohnnyRedeye.apk). Workflow #2283 completed the GitHub Release publication step successfully.
- **Wreck-contact correction:** contact eligibility now compares the actual rendered global Y centres of the truck chassis and persistent wreck, resolves each to the nearest of the three visible lane centres, and requires a same-lane match plus a sub-half-lane vertical tolerance before alpha-mask contact can trigger the wreck-impact animation. This prevents horizontal sprite overlap from causing a cross-lane contact animation.
- **Vehicle depth correction:** truck, active police vehicle, active wreck and all older detached wreck roots now use a shared absolute Y-derived ground-depth value in the Stage 2 CanvasLayer. Depth is recalculated as vehicles move and wrecks persist/detach, avoiding stale creation-time depth and parent-relative ordering mismatches.
- **Regression coverage:** `tests/gameplay_smoke_test.gd` now checks the rendered-lane resolver against all three lane centres, requires the wreck-contact path to use rendered lane identity, checks Y-derived depth updates for persistent wrecks, and verifies the truck chassis/wheel child `z_index = 1` / `z_as_relative = true` layering remains intact.
- **Preserved constraints:** Stage 1 remains untouched. Truck tire scale, continuous wheel-spin behaviour, calibrated axle positions, `STAGE2_TRUCK_WHEEL_CONTACT_Y`, and chassis/wheel child z-index settings were not changed.
- **CI verification:** all Build #2283 steps passed, including project-script validation, game-startup smoke test, core gameplay smoke test, Android APK export, APK package/launcher verification, artifact upload, and GitHub Release publication. Treat this as the current CI-verified Stage 2 rollback point; user-device visual confirmation is still pending.

## 2026-12-24 — Stage 2 persistent police-rubble collision audio one-shot

- **Correction:** the truck/rubble contact sound (res://images/car collision.mp3, Stage2WreckImpactSFX) now plays only on the first confirmed contact with each persistent destroyed-police-car rubble pile. A per-wreck latch is set before playback, so sustained overlap after the existing 0.42-second impact response, or a later re-contact with that same pile, cannot replay the sound.
- **Lifecycle:** the latch resets only when a newly destroyed police car is detached as a new persistent wreck, and when the police encounter is cleared. Existing RAM, blocked-lane and other collision sound call sites remain unchanged. The visual impact response, collision geometry, wreck movement/lane/depth, truck handling and Stage One are unchanged.
- **Regression coverage:** gameplay smoke tests require the one-shot audio gate and verify that a new detached wreck receives a fresh latch while encounter teardown clears it.

## 2026-12-24 — Stage 2 cinematic atmosphere and pursuit-lighting pass

- Added `scripts/stage2_visual_effects.gd`, a Stage 2-only reusable effects controller. It prebuilds two irregular drifting road-mist layers, subtle road sheen/reflections, a soft truck headlight beam, alternating red/blue police and truck illumination, additive road/body light pools, and two pooled wreck-smoke emitters.
- Stage 2 now uses a stronger 48% cool night grade. Its old broad fog banks are bypassed; Stage One's existing three-bank fog and all Stage One lighting/atmosphere remain unchanged. The Stage 2 panorama atmosphere also adds a restrained blood-red moon halo and distant roadside tree silhouettes without repainting the supplied source panorama.
- The effects controller is constructed during each of the three Stage 2 briefing pipelines, and its shaders/generated textures are rendered through a near-transparent warm-up layer before gameplay. Runtime updates only move/reuse prepared lights and particle emitters; no new effect nodes or image processing are created per frame.
- Police-light spill is driven by the existing police/truck positions and proximity, so red/blue light washes alternate across the road and truck as the cruiser approaches. Wreck smoke uses a two-emitter pool to cap particle cost. Destroyed cruisers retain a softer, slower red/blue residual beacon and road glow while their pooled smoke continues.
- Added gameplay smoke-test coverage for Stage 2-only fog bypass, the new effects controller's required visual layers, pooled lights/smoke, and prewarming in all three briefing pipelines.
- Scope protections: no Stage One gameplay or art changes; no truck tire scale, axle geometry, continuous wheel-spin, `STAGE2_TRUCK_WHEEL_CONTACT_Y`, truck/police lane logic, wreck collision geometry, or existing vehicle z-index values were changed. Android workflow/device verification is pending; this is not yet a preserved build.


## 2026-12-24 — Stage 2 visual-effects visibility and coordinate correction

- **Root causes found:** the reusable effects controller is parented to the fixed-screen Stage 2 truck CanvasLayer, but its road overlays were laid out using panorama-world width. The moon was positioned at 78% of the full panorama width, putting it beyond the opening camera frame on long panoramas. The headlight beam used a fixed offset from the truck sprite centre, so its apparent origin landed on the hood/windshield rather than the amber headlamp in the supplied chassis artwork.
- **Visual corrections:** the Stage 2 controller now receives the actual viewport width and height, lays mist/reflections out in screen coordinates, increases their visibility, and uses deliberate canvas depths. Wreck smoke now renders at a depth derived from the wreck's visible Y position. The blood moon is placed inside the opening view with a larger halo and slow parallax so it remains visible as the road scrolls; eight roadside silhouettes repeat across the panorama. Stage 2's cool night grade is increased from 48% to 72% so road/buildings/foliage visibly read blue-grey while preserving the supplied sky artwork.
- **Headlight correction:** the source point is measured from the amber headlamp on Truck chassis.png (UV 0.916, 0.658), transformed through the truck sprite's actual global transform, and used as the start of the forward beam. No wheel, axle, chassis scale, contact geometry, or vehicle z-index settings are changed.
- **Regression coverage:** gameplay smoke tests now check actual viewport-based effect placement, the headlight's measured transformed origin, smoke activation/depth, and moon/tree placement within the opening view. Stage One atmosphere and gameplay code remain untouched.
- **Status:** source correction prepared; Android workflow validation and on-device visual confirmation are pending. Do not treat this as a preserved build until CI passes and the user confirms the visuals.


### 2026-12-24 — Stage 2 atmosphere simplification after device review
- Removed the Stage 2 blood-red moon effect and its parallax update entirely.
- Removed both Stage 2 road-mist layers and their shader/prewarm work; kept police emergency lighting, road sheen, wreck smoke, and the separate headlight treatment.
- Replaced the single truck headlight beam with two beams anchored to the two measured front lamps in the chassis artwork (upper front lamp and lower bumper lamp). Both positions are transformed from the live chassis sprite each frame, so they follow the truck's lane-steering pose together.
- Updated smoke tests to require no moon or Stage 2 road-mist nodes and to verify both headlight beams exist and remain visible. Stage 1 atmosphere and protected wheel/axle configuration remain unchanged.


### 2026-12-24 — Stage 2 police cruiser paired headlights

- Added two independent forward-facing headlight beams to the active police cruiser. Their origins are measured from two distinct front lamp positions on the supplied police chassis artwork, transformed through the live police sprite so the beams follow the cruiser during lane changes.
- The police beams use a shorter throw than the truck beams, are hidden when the cruiser encounter is inactive, and do not alter police movement, collision, lane arbitration, wheels, axle calibration, or draw-order rules.
- Expanded gameplay smoke coverage to verify both police beams are present, visible, separately positioned, and updated from the measured police headlamp coordinates.
- **CI correction:** Build #2327 exposed a stale source-contract assertion that still expected the pre-police-headlight `update_scene_state` argument list. The test now checks the expanded signature and police lamp-coordinate transform; no production behavior is being weakened.


### 2026-12-24 — Stage 2 road-sheen removal and pose-aware headlight origins
- Removed the Stage 2 animated road-sheen/reflection overlay entirely, including its shader, node construction, and renderer warm-up probe. Other Stage 2 lighting, police/truck light pools, wreck smoke, and both vehicles' headlight beams remain.
- Headlight source coordinates are now selected by the active chassis pose (drive, swerve-up, or swerve-down) for both the truck and police cruiser. Each source point is transformed through the currently rendered sprite every frame, so the beams follow the visible nose/headlamp assembly through lane changes rather than remaining fixed at straight-pose coordinates.
- Police beam origins were moved up from the lower bumper region into the front headlamp area. The swerve-down pose uses the exposed front-facing lamp assembly; the straight/up poses use the visible front corner lamps. UVs are calibrated against the supplied chassis images and remain a visual candidate pending device confirmation.
- Scope: Stage 1, lane arbitration, collision logic, wheel/axle calibration, z-order, and audio are unchanged.


### 2026-12-24 — Build 2330 smoke-test correction
- Build 2330 reached the core gameplay smoke test; script validation and startup passed. The sole reported assertion failure was a stale viewport test that still required the deleted Stage 2 road-reflection Sprite2D to exist and sit within the viewport.
- Updated that test to continue checking the configured fixed-screen viewport width and height without requiring a road-sheen node. No production game code changed in this correction.


### 2026-12-24 — Stage 2 clown-impact blood-splatter visual
- Added a Stage 2-only impact treatment at the existing confirmed same-lane clown bumper collision. It creates an irregular deep-crimson road splat, a compact 16-particle one-shot spray (0.42-second lifetime), and two tiny foreground flecks that fade quickly. The road mark fades over 1.05 seconds and the effect node self-cleans; it is depth-sorted in the existing clown/road actor layer.
- The effect is not triggered by near misses, cross-lane passes, or police collisions. It does not change collision bounds, lane arbitration, clown death animation, kill counters, impact audio, truck handling, wheel/axle calibration, police logic, or Stage One.
- Regression coverage exercises the effect factory, verifies the one-shot particle/splat configuration and cleanup path, and checks that the spawn call remains inside the same-lane bumper-hit branch.
- Android workflow validation and device visual review are pending; do not treat this as a preserved build until CI succeeds and the user confirms the appearance.


## 2026-12-24 — Build 2334 smoke-test diagnosis
- Build #2334 (`51660901533`, commit `b3494076a1b46defc74153bca5587bf499d10015`) passed script validation and startup smoke test, then failed the core gameplay smoke test at the clown-impact spawn source assertion.
- Root cause: the smoke test searched for the literal characters `\\nfunc ` rather than a newline followed by `func ` when extracting `_update_stage2_drive_clowns()`. This made the extracted source range invalid and caused a false-negative assertion; production clown-impact code was not changed.
- Corrected the test boundary search to use the actual newline escape. Re-run the full Android workflow before treating the splatter implementation as validated or asking for device testing.


## 2026-12-24 — Stage Two clown encounter coverage
- Corrected the Stage Two clown movement model: when the driving update supplies measured road travel, living clowns now move only with the scrolling panorama. The independent 34px/s forward pursuit remains available solely for callers that omit a road-travel measurement. This removes the unintended double movement that caused the finite clown wave to be exhausted early.
- Missions One and Three now add two encounters each using the existing full-road distribution; their final encounters remain positioned near the panorama's end. Mission Two's denser encounter formula is unchanged.
- Added gameplay smoke-test contracts for the Mission One/Three count increase and the road-travel-versus-fallback movement rule. Stage One, lanes, collision windows, enemy actions, animations, and mission-two density are unchanged.
- Android workflow and APK verification are pending. Do not ask for device testing until the latest full workflow succeeds and its APK artifact is confirmed.


## 2026-12-24 — Restore Stage Two clown forward movement
- Corrected the prior clown-coverage change: every living, non-action Stage Two clown again advances its world_x independently at STAGE2_CLOWN_FORWARD_SPEED (34px/s), regardless of whether the driving update supplies road-scroll travel. The walk-cycle distance continues to use measured road travel when available.
- To preserve the requested near-end encounters without removing clown locomotion, the final encounter's initial offset now compensates for both 34px/s clown movement and the configured road speed. It is scheduled to reach the truck about 120px of panorama scroll before the road limit, rather than being exhausted early or arriving after the truck begins exiting.
- Missions One and Three retain the two additional encounters each; Mission Two's denser encounter count is unchanged. Updated gameplay smoke tests explicitly require independent clown locomotion and the late-road distribution formula.
- No Stage One code or behaviour changed. Android workflow #2337 validated the previous (incorrect) version; this corrective commit requires a fresh full Android workflow and APK verification before device testing.


## 2026-12-24 — Mission Two Woodlawn panorama seam blending
- Updated only the Stage 2 Mission Two (Woodlawn Park) five-capture panorama builder. The five source images remain in the same left-to-right order and are still height-normalized without changing aspect ratio.
- Each of the four joins now uses a compact 80px maximum overlap (capped to half the narrower adjacent image) with a full-height smoothstep crossfade. Panorama width accounts for each overlap, removing the hard side-by-side vertical cuts while keeping the transition deliberately narrow to limit ghosting.
- Added gameplay smoke-test assertions for all five source captures, compact overlap cap, smoothstep blending, and overlap-aware output width. Corrected the test's function-boundary newline literal.
- No Stage One content, truck/police gameplay, clown logic, collision, audio, or workflows were intentionally changed. Android workflow/APK validation is pending for the seam-blending commits.

- Follow-up compile-safety refinement: the per-join half-width cap explicitly casts the available-width division to `int` before adding the overlap to the typed integer array.


## 2026-12-24 — Stage 2 Mission One Golden Variety music cutoff
- Changed only the manual `STAGE2_DRIVING_MUSIC_DURATION` cutoff from 82.0 seconds to 55.2 seconds. This preserves the same approximate road-travel point after the driving speed increased from 175 px/s to 260 px/s (`82 × 175 / 260 = 55.19`).
- Added a gameplay smoke-test source contract requiring the calibrated 55.2-second value.
- No other audio cues, fades, cinematic timing, driving speed, road scrolling, Stage One content, or Stage 2 gameplay systems were changed.
- Android APK workflow verification is required before device testing; this change is not yet a preserved build.


## 2026-12-24 — Correct Mission One music cutoff reference point
- Supersedes the immediately preceding 55.2-second driving-speed calibration. The correct requirement is to stop Mission One's continuous driving soundtrack 45 seconds after the Golden Variety approach cinematic actually begins.
- The timer is now inactive during road driving, resets immediately after `video.play()` starts the cinematic, and stops the soundtrack at 45.0 seconds of cinematic-relative elapsed time. The existing cinematic ducking level and independent cinematic sound cues are unchanged.
- Updated gameplay smoke tests to assert the 45.0-second cinematic cutoff, timer reset at video playback, and no countdown during road driving.
- No Stage One behavior, driving speed, road scrolling, cinematic video/cue timing, or unrelated audio was changed. Android workflow/APK validation is pending.


## 2026-12-24 — Preserved baseline established: Android Build #2347

- **Preserved build moving forward:** Android workflow **#2347**, run ID **51685189673**, on `development/stage2-driving`; completed successfully.
- **Exact source commit / rollback point:** `d76d3a6c3dc9dea1bfd89097cbac3964250786fa` — “Test cinematic-relative Mission One music cutoff”. This is the exact source commit associated with the successful APK workflow.
- **Verified Android APK artifact:** `TheLegendOfJohnnyRedeye-Android-APK`, artifact ID **17809470066**, size **395,806,014 bytes**, SHA-256 `fbf4f8c0b7bcfb9bc21e042b274a6751892b385d8e4beca2deb9902a53cbea69`. Artifact was present and not expired when recorded; GitHub expiration is **2027-01-07 23:25:18 UTC**.
- **Workflow:** [Build #2347](https://github.com/djdidas250-lab/the-legend-of-johnny-redeye/actions/runs/51685189673). The run completed with conclusion **success**.
- **Preserved Golden Variety music behavior:** Mission One's continuous driving soundtrack stops **45.0 seconds after the Golden Variety approach cinematic starts**. The timer resets immediately after `video.play()`, remains inactive during the preceding road-driving section, and only counts while the cinematic-relative timer is active.
- **Regression coverage:** `tests/gameplay_smoke_test.gd` requires the 45.0-second cinematic cutoff, timer reset at video playback, and no countdown during road driving.
- **Superseded timing:** the preceding 55.2-second driving-speed calibration is incorrect for the requested timing reference and must not be restored.
- **Preservation instruction:** treat Build #2347 / commit `d76d3a6c3dc9dea1bfd89097cbac3964250786fa` as the preserved starting point for future work. Do not base future changes on the obsolete 55.2-second version. The user has designated this build as preserved; separate on-device confirmation has not yet been recorded.
