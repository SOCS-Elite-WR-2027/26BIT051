# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [bbb0a6b] - 2026-12-31 14:42:56 IST

- **Progression**: `3bc3336` --> `bbb0a6b`
- **Old Commit Hash**: `3bc3336`
- **New Commit Hash**: `bbb0a6b`
- **Timestamp (IST)**: `2026-12-31 14:42:56 IST`
- **Commit Message**: `style(nav): polish mobile bottom navigation bar`

### Progression Summary
Polished the mobile bottom navigation with a subtle glass-style container.
Added soft border and shadow while keeping the bottom-nav position unchanged.
Kept the responsive rail layout for wider screens intact.
This improves visual consistency with the updated blue brand theme.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit only adjusts navigation styling and does not include keylogger logs.
No keylogger log contents were compared or included in this report.

---

## [6905726] - 2026-12-31 14:42:41 IST

- **Progression**: `4b411f3` --> `6905726`
- **Old Commit Hash**: `4b411f3`
- **New Commit Hash**: `6905726`
- **Timestamp (IST)**: `2026-12-31 14:42:41 IST`
- **Commit Message**: `feat(brand): apply Gapora logo image and blue theme`

### Progression Summary
Applied the provided Gapora logo image across the app branding assets.
Updated the logo widget to render the real logo image on splash and headers.
Matched the app theme to the logo's blue palette for a consistent brand look.
Registered logo assets in pubspec for Flutter builds.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit updates branding assets/theme only and does not include keylogger logs.
No keylogger log contents were compared or included in this report.

---

## [df64583] - 2026-12-31 13:32:42 IST

- **Progression**: `db890f2` --> `df64583`
- **Old Commit Hash**: `db890f2`
- **New Commit Hash**: `df64583`
- **Timestamp (IST)**: `2026-12-31 13:32:42 IST`
- **Commit Message**: `feat(i18n): add Tamil-English toggle and localize screens`

### Progression Summary
Added a simple language controller with English/Tamil support and EN/தமிழ் toggle on Home.
Wired language scope into the app and localized navigation labels.
Localized key UI text across Home, Checklist, Gap Checker, and Help screens.
This makes the app switchable between Tamil and English without breaking existing flows.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit adds language support/UI localization only and does not include keylogger logs.
No keylogger log contents were compared or included in this report.

---

## [82377e8] - 2026-12-31 13:32:22 IST

- **Progression**: `5589a6c` --> `82377e8`
- **Old Commit Hash**: `5589a6c`
- **New Commit Hash**: `82377e8`
- **Timestamp (IST)**: `2026-12-31 13:32:22 IST`
- **Commit Message**: `feat(services): add official government links to services`

### Progression Summary
Added official government website links for each service in the catalog.
Updated service details to show an Open official website action.
Kept existing search/filter behavior while improving service usefulness.
This helps users move from discovery to official application portals.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit updates service data/UI only and does not include keylogger logs.
No keylogger log contents were compared or included in this report.

---

## [5572311] - 2026-12-31 13:32:00 IST

- **Progression**: `c163a43` --> `5572311`
- **Old Commit Hash**: `c163a43`
- **New Commit Hash**: `5572311`
- **Timestamp (IST)**: `2026-12-31 13:32:00 IST`
- **Commit Message**: `build(deps): add url_launcher for official service links`

### Progression Summary
Added url_launcher dependency for opening official government service websites.
Updated Android manifest queries to allow launching external https links.
Updated lockfile with resolved plugin dependencies.
This enables the Services screen to open official portals safely.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit adds link-launch dependencies/config only and does not include keylogger logs.
No keylogger log contents were compared or included in this report.

---

## [c55b5ce] - 2026-12-31 13:15:57 IST

- **Progression**: `b498d7d` --> `c55b5ce`
- **Old Commit Hash**: `b498d7d`
- **New Commit Hash**: `c55b5ce`
- **Timestamp (IST)**: `2026-12-31 13:15:57 IST`
- **Commit Message**: `chore(git): ignore local APK and AAB release binaries`

### Progression Summary
Updated .gitignore to ignore local APK/AAB binaries under apk/.
Added an explicit ignore rule for Source-Code/build/ outputs.
This prevents accidental commits of large generated release artifacts.
Source documentation remains tracked while binaries stay local.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [7d1455f] - 2026-12-31 13:15:55 IST

- **Progression**: `ca5535e` --> `7d1455f`
- **Old Commit Hash**: `ca5535e`
- **New Commit Hash**: `7d1455f`
- **Timestamp (IST)**: `2026-12-31 13:15:55 IST`
- **Commit Message**: `docs(apk): record release apk build output`

### Progression Summary
Updated apk/README.md with the latest local Gapora release build details.
Recorded app version, output filename, and build command for reference.
Kept the note that APK binaries are not committed unless explicitly requested.
This documents the release artifact without adding binary files to git.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [cced0f8] - 2026-12-31 13:15:54 IST

- **Progression**: `a662ecf` --> `cced0f8`
- **Old Commit Hash**: `a662ecf`
- **New Commit Hash**: `cced0f8`
- **Timestamp (IST)**: `2026-12-31 13:15:54 IST`
- **Commit Message**: `docs(source): update Source-Code README for Gapora features`

### Progression Summary
Updated the Source-Code README to describe the completed Gapora app features.
Documented run, test, and release APK build commands for developers.
Refreshed the structure section to include services/local storage responsibilities.
This keeps project documentation aligned with the implemented app.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [baad911] - 2026-12-31 13:15:53 IST

- **Progression**: `4ede6b1` --> `baad911`
- **Old Commit Hash**: `4ede6b1`
- **New Commit Hash**: `baad911`
- **Timestamp (IST)**: `2026-12-31 13:15:53 IST`
- **Commit Message**: `fix(android): simplify kotlin build config for release build`

### Progression Summary
Removed an incompatible kotlin compilerOptions block from Android build config.
This fixes the release APK Gradle build failure in the current project setup.
Java compile compatibility settings remain configured for JVM 17.
The release APK build completes successfully after this change.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [594fd77] - 2026-12-31 13:15:52 IST

- **Progression**: `814b1cf` --> `594fd77`
- **Old Commit Hash**: `814b1cf`
- **New Commit Hash**: `594fd77`
- **Timestamp (IST)**: `2026-12-31 13:15:52 IST`
- **Commit Message**: `test(app): stabilize widget test for checklist storage`

### Progression Summary
Updated the widget test to initialize mocked SharedPreferences values.
This stabilizes app startup during tests because Checklist storage loads on launch.
The existing splash-to-shell navigation assertions were preserved.
Flutter analyze and widget tests pass with the updated setup.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [047a656] - 2026-12-31 13:15:51 IST

- **Progression**: `78358d9` --> `047a656`
- **Old Commit Hash**: `78358d9`
- **New Commit Hash**: `047a656`
- **Timestamp (IST)**: `2026-12-31 13:15:51 IST`
- **Commit Message**: `feat(services): add service details bottom sheet`

### Progression Summary
Enhanced the Services screen with tappable service cards and detail bottom sheets.
The details view shows service category, description, and next-step guidance.
Existing search and category filtering behavior was kept unchanged.
This makes service discovery more useful without adding backend dependencies.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [5462599] - 2026-12-31 13:15:49 IST

- **Progression**: `f1df427` --> `5462599`
- **Old Commit Hash**: `f1df427`
- **New Commit Hash**: `5462599`
- **Timestamp (IST)**: `2026-12-31 13:15:49 IST`
- **Commit Message**: `feat(navigation): wire gap checker actions to app tabs`

### Progression Summary
Updated the app shell to pass tab-navigation callbacks to Gap Checker.
This allows Gap Checker results to open Services or Checklist directly.
Existing tab navigation and responsive shell behavior were preserved.
The change connects the main app features into a complete flow.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [4500dfb] - 2026-12-31 13:15:48 IST

- **Progression**: `da20e30` --> `4500dfb`
- **Old Commit Hash**: `da20e30`
- **New Commit Hash**: `4500dfb`
- **Timestamp (IST)**: `2026-12-31 13:15:48 IST`
- **Commit Message**: `feat(gap-checker): add interactive gap assessment flow`

### Progression Summary
Replaced the Gap Checker placeholder with an interactive question-based flow.
The screen now calculates missing items and shows recommended actions.
Added navigation actions to Services and Checklist from the results view.
This completes the core gap-checking feature for the citizen-assist flow.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [eea224f] - 2026-12-31 13:15:47 IST

- **Progression**: `f5a4121` --> `eea224f`
- **Old Commit Hash**: `f5a4121`
- **New Commit Hash**: `eea224f`
- **Timestamp (IST)**: `2026-12-31 13:15:47 IST`
- **Commit Message**: `feat(checklist): make checklist interactive and persistent`

### Progression Summary
Replaced the static checklist with an interactive, stateful checklist screen.
Users can toggle completion, add custom documents, reset defaults, and see progress.
Checklist state is loaded and saved through the local storage service.
The screen keeps the existing blue-green glass UI and responsive layout.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [fe5d0b0] - 2026-12-31 13:15:46 IST

- **Progression**: `a917609` --> `fe5d0b0`
- **Old Commit Hash**: `a917609`
- **New Commit Hash**: `fe5d0b0`
- **Timestamp (IST)**: `2026-12-31 13:15:46 IST`
- **Commit Message**: `feat(checklist): add local checklist storage service`

### Progression Summary
Added a ChecklistStorage service using shared_preferences for local persistence.
Defined default document checklist items for citizen-assist onboarding.
Implemented safe load/save handling with fallback to defaults on errors.
This enables checklist progress to persist across app sessions.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [14127eb] - 2026-12-31 13:15:45 IST

- **Progression**: `d44e3e8` --> `14127eb`
- **Old Commit Hash**: `d44e3e8`
- **New Commit Hash**: `14127eb`
- **Timestamp (IST)**: `2026-12-31 13:15:45 IST`
- **Commit Message**: `feat(checklist): add checklist item model`

### Progression Summary
Added a ChecklistItem model for document checklist entries.
Included fields for id, title, subtitle, completion state, and custom-item flag.
Added map serialization helpers for local storage persistence.
This model supports the upcoming interactive checklist feature.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [bd52656] - 2026-12-31 13:15:43 IST

- **Progression**: `9993fc8` --> `bd52656`
- **Old Commit Hash**: `9993fc8`
- **New Commit Hash**: `bd52656`
- **Timestamp (IST)**: `2026-12-31 13:15:43 IST`
- **Commit Message**: `build(deps): add shared_preferences for local storage`

### Progression Summary
Added shared_preferences dependency to support local persistence in Gapora.
Updated pubspec lockfile to capture the resolved dependency graph.
This prepares the app for storing checklist progress on device.
No existing UI behavior was changed by this dependency addition.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log, 2026-12-31__13-01-52.log).
Their contents were not read or accessed, per repository safety instructions.
This commit was created during the local finalization pass and does not include keylogger log files.
No keylogger log contents were compared or included in this report.

---

## [6be1817] - 2026-12-31 12:35:28 IST

- **Progression**: `240ee75` --> `6be1817`
- **Old Commit Hash**: `240ee75`
- **New Commit Hash**: `6be1817`
- **Timestamp (IST)**: 2026-12-31 12:35:28 IST
- **Commit Message**: eat(home): add dashboard shortcuts and working services search

### Progression Summary
Built a modern Home dashboard with welcome text, search entry, shortcuts, and popular service links.
Added a working government services search with category filters and real-time results on the Services screen.
Introduced a shared service catalog model to power search and dashboard service shortcuts.
Wired Home actions to switch tabs and pass search queries into the Services screen.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log).
Their contents were not read or accessed, per repository safety instructions.
This commit is limited to Prompt 5/6 dashboard and services search updates in Source-Code.
No keylogger log contents were compared or included in this report.

---

## [f556e5a] - 2026-12-31 12:24:06 IST

- **Progression**: `db591c5` --> `f556e5a`
- **Old Commit Hash**: `db591c5`
- **New Commit Hash**: `f556e5a`
- **Timestamp (IST)**: 2026-12-31 12:24:06 IST
- **Commit Message**: eat(ui): add Gapora logo to splash and header

### Progression Summary
Added a reusable Gapora logo widget and placed it in the Home header and wide-screen navigation rail.
Created an in-app splash screen that shows the Gapora logo before opening the main app shell.
Updated Android launch splash backgrounds with branded blue-green colors and centered launcher icon.
Adjusted routing and tests so the app starts at splash and then renders the main tabs.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log).
Their contents were not read or accessed, per repository safety instructions.
This commit is limited to Prompt 4 logo/splash/header UI changes in Source-Code.
No keylogger log contents were compared or included in this report.

---

## [399f5a7] - 2026-12-31 12:17:57 IST

- **Progression**: `b654ca6` --> `399f5a7`
- **Old Commit Hash**: `b654ca6`
- **New Commit Hash**: `399f5a7`
- **Timestamp (IST)**: 2026-12-31 12:17:57 IST
- **Commit Message**: eat(theme): unify blue-green theme with clean typography and rounded cards

### Progression Summary
Refined the Gapora theme to a consistent blue-green palette across light and dark modes.
Standardized typography with clearer heading, label, and body styles for a cleaner reading experience.
Unified rounded card and surface styling across navigation, buttons, inputs, and containers.
Kept the glass visual direction while aligning component colors and spacing for consistency.

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log).
Their contents were not read or accessed, per repository safety instructions.
This commit is limited to the theme consistency update in Source-Code/lib/theme/app_theme.dart.
No keylogger log contents were compared or included in this report.

---

## [6f845ff] - 2026-12-31 12:09:37 IST

- **Progression**: `9942621` --> `6f845ff`
- **Old Commit Hash**: `9942621`
- **New Commit Hash**: `6f845ff`
- **Timestamp (IST)**: 2026-12-31 12:09:37 IST
- **Commit Message**: eat(app): bootstrap Gapora citizen assist shell

### Progression Summary
Rebranded the Source-Code Flutter app from RainWater Calculator to Gapora (com.example.gapora) with a clean lib/ folder structure.
Added a responsive Material 3 shell with bottom navigation on phones and a navigation rail on wider screens.
Implemented starter screens for Home, Services, Gap Check, Checklist, and Help aligned to the citizen-assist purpose.
Applied a modern blue-green glass design and verified the app with flutter analyze (no issues) and flutter test (all passed).

### Keylogger Report
Untracked keylogger log files exist in setup/keylogger/Windows/logs/ (including 2026-12-31__11-36-15.log, 2026-12-31__11-48-13.log, 2026-12-31__12-00-00.log).
Their contents were not read or accessed, per repository safety instructions.
Based on the commit scope, this change covers the Prompt 1 Gapora bootstrap in Source-Code (rename, new screens/widgets, theme, and tests).
No keylogger log contents were compared or included in this report.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---

