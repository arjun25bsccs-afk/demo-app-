# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [f78fc25] - 2026-12-31 15:49:17 IST

- **Progression**: `f482e7b` --> `7ca9853` --> `f78fc25`
- **Old Commit Hash**: `f482e7b`
- **New Commit Hash**: `f78fc25`
- **Timestamp (IST)**: `2026-12-31 15:49:17 IST`
- **Commit Message**: `forgot -password`

### Progression Summary
Created ForgotPasswordScreen in Source-Code/lib/screens/forgot_password_screen.dart with email validation and a frontend-only confirmation state without sending emails or connecting to a server.
Added Back to sign in and Use a different email actions in the confirmation state.
Wired ForgotPasswordScreen into LoginScreen and RainWaterApp, and added widget tests in Source-Code/test/forgot_password_test.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__15-02-05.log is the latest log file and captures the M8 prompt requesting a forgot-password screen with email validation and a frontend-only confirmation state.
It also records the /commit-progression-changelog-builder command with the "forgot -password" commit message.
The forgot-password screen, routing updates, and widget tests were generated and verified in the Flutter project rather than typed manually in the log.

---

## [f482e7b] - 2026-12-31 15:42:01 IST

- **Progression**: `c8693f4` --> `1b5e9c6` --> `f482e7b`
- **Old Commit Hash**: `c8693f4`
- **New Commit Hash**: `f482e7b`
- **Timestamp (IST)**: `2026-12-31 15:42:01 IST`
- **Commit Message**: `registration screen`

### Progression Summary
Created RegisterScreen in Source-Code/lib/screens/register_screen.dart with name, email, password, and confirm password fields, input validation, and independent password visibility toggles.
Simulated local account creation without real authentication and added navigation between LoginScreen and RegisterScreen in app.dart and login_screen.dart.
Added widget tests in Source-Code/test/register_test.dart covering validation, password matching, visibility toggles, and navigation callbacks.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__15-02-05.log is the latest log file and captures the M7 prompt requesting an account registration screen with name, email, password, and confirmation fields.
It also records the /commit-progression-changelog-builder command with the "registration screen" commit message.
The registration screen, routing updates, and widget tests were generated and verified in the Flutter project rather than typed manually in the log.

---

## [c8693f4] - 2026-12-31 15:35:19 IST

- **Progression**: `e493ccd` --> `b23983b` --> `c8693f4`
- **Old Commit Hash**: `e493ccd`
- **New Commit Hash**: `c8693f4`
- **Timestamp (IST)**: `2026-12-31 15:35:19 IST`
- **Commit Message**: `login screen`

### Progression Summary
Added obscureText support to AppTextField in Source-Code/lib/widgets/app_text_field.dart.
Created LoginScreen in Source-Code/lib/screens/login_screen.dart with responsive layout, email/password validation, password visibility toggle, frontend-only demo sign-in, and guest/back navigation.
Wired LoginScreen into OnboardingScreen and RainWaterApp, and added widget tests in Source-Code/test/login_test.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__15-02-05.log is the latest log file and captures the M6 prompt requesting a responsive login screen with email/password validation and frontend-only demo behavior.
It also records the /commit-progression-changelog-builder invocation with the "login screen" commit message.
The login screen implementation, app routing updates, and widget tests were generated and verified in the Flutter project rather than typed manually in the log.

---

## [e493ccd] - 2026-12-31 15:28:58 IST

- **Progression**: `668cc78` --> `0bf189f` --> `e493ccd`
- **Old Commit Hash**: `668cc78`
- **New Commit Hash**: `e493ccd`
- **Timestamp (IST)**: `2026-12-31 15:28:58 IST`
- **Commit Message**: `onboarding screen`

### Progression Summary
Rebuilt OnboardingScreen in Source-Code/lib/screens/onboarding_screen.dart as a 4-page PageView introducing Salary Scope, salary benchmarking, anonymous salary sharing, and main app features.
Added animated page indicator dots, a top-right Skip button, Back/Next controls, and Get started / Sign in actions on the final page.
Updated Source-Code/test/widget_test.dart to verify navigation across all four onboarding pages and the Skip flow.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__15-02-05.log is the latest log file and captures the M5 prompt requesting the Salary Scope onboarding pages and navigation.
It also records the /commit-progression-changelog-builder command with the "onboarding screen" commit message.
The onboarding page content, navigation state, and widget tests were generated and verified in the Flutter project rather than typed manually in the log.

---

## [668cc78] - 2026-12-31 15:22:16 IST

- **Progression**: `d86a2d8` --> `75c9280` --> `668cc78`
- **Old Commit Hash**: `d86a2d8`
- **New Commit Hash**: `668cc78`
- **Timestamp (IST)**: `2026-12-31 15:22:16 IST`
- **Commit Message**: `splash screen`

### Progression Summary
Added a branded SplashScreen in Source-Code/lib/screens/splash_screen.dart with Salary Scope branding, fade/scale entrance animation, loading indicator, and timed transition.
Added OnboardingScreen in Source-Code/lib/screens/onboarding_screen.dart with Get started and Sign in actions using the shared AppCard and AppButton components.
Wired the splash-to-onboarding-to-main-shell flow in app.dart and added widget tests in test/widget_test.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__15-02-05.log is the latest log file and captures the M4 prompt requesting a Salary Scope splash screen transitioning to onboarding or login.
It also records the /commit-progression-changelog-builder invocation with the "splash screen" commit message and the follow-up push request.
The Dart screen and test files were generated and verified in the Flutter project rather than typed manually in the log.

---

## [d86a2d8] - 2026-12-31 15:15:22 IST

- **Progression**: `560a937` --> `20e3219` --> `d86a2d8`
- **Old Commit Hash**: `560a937`
- **New Commit Hash**: `d86a2d8`
- **Timestamp (IST)**: `2026-12-31 15:15:22 IST`
- **Commit Message**: `create reusable UI components`

### Progression Summary
Created reusable UI widgets in Source-Code/lib/widgets/ including AppButton, AppTextField, AppCard, AppTopBar, AppBottomNavBar, AppSectionHeader, and AppLoadingIndicator/AppLoadingOverlay.
Refactored app.dart and all four screens (dashboard, calculator, history, guide) to use the shared widgets and avoid duplicating app bars, navigation bars, cards, and buttons.
Added widget tests in Source-Code/test/widgets_test.dart covering the new reusable components.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__15-02-05.log is the latest log file and captures the M3 prompt requesting reusable buttons, text fields, cards, app bars, navigation elements, and loading indicators.
It also records the /commit slash command with the "create reusable " commit message and the follow-up push request.
The widget files and tests themselves were generated and verified in the Flutter project rather than typed manually in the log.

---

## [560a937] - 2026-12-31 15:07:09 IST

- **Progression**: `7a69712` --> `560a937`
- **Old Commit Hash**: `7a69712`
- **New Commit Hash**: `560a937`
- **Timestamp (IST)**: `2026-12-31 15:07:09 IST`
- **Commit Message**: `establish application theme`

### Progression Summary
Established a navy blue, teal, and white design system in Source-Code/lib/theme/ with dedicated color, spacing, typography, and style tokens.
Configured light and dark Material 3 ThemeData in app_theme.dart covering buttons, cards, inputs, navigation bar, chips, and snackbars.
Updated dashboard_screen.dart to adopt the new theme tokens and hero card styles, and added unit and widget tests in test/theme_test.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__15-02-05.log is the latest log file in the session and records terminal navigation (`cd demo-app`, `Get-ChildItem`, `git status`).
It also captures the user prompt instructing to push the changes accumulated so far to GitHub.
The log reflects only the terminal and prompt interaction rather than manual typing of the theme files, which were generated and verified via Flutter tests.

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
