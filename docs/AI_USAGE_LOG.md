# AI Usage Log — Notice 101

This log records the actual AI prompts used during the development of **Notice 101**, in chronological order, along with the resulting actions and engineering verification performed.

---

## Prompt 1 — Full Technical Specification & Architecture Planning

**Prompt:**
> Act as a Senior Flutter Engineer, Mobile App Architect, UI/UX Designer, and Code Reviewer. I am completing a technical assessment for the Junior Product Engineer (Flutter) position at 10 Minute School. Your task is to build a complete, professional, production-quality Flutter application named: Notice 101. Read the attached `Assessment Brief.pdf` completely before starting development. Treat it as the primary source of truth for all requirements, UI references, colors, interactions, and deliverables... *(Full structured specification covering Clean Architecture, Riverpod codegen, GoRouter, Dio Mock API, Freezed, SharedPreferences, easy_localization EN/BN, Light/Dark themes, optimistic updates & rollback, loading/empty/error states, 12 notices, bonus features, tests, README, AI usage log, and Git commits.)*

**Outcome & Verification:**
- Inspected the existing Flutter project structure (`Flutter 3.47.9`, `Dart 3.13.7`) and extracted all 4 pages of `Assessment Brief.pdf` (wireframes, palette `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`, endpoints, and the 5 starter notices `n_001`–`n_005`).
- Initialized Git and installed compatible versions of `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`, `build_runner`, `go_router`, `dio`, `freezed`, `freezed_annotation`, `json_annotation`, `json_serializable`, `easy_localization`, `shared_preferences`, and `url_launcher`.
- Created `assets/data/notices.json` (12 fictional notices preserving `n_001`–`n_005` + 7 realistic school notices), `assets/translations/en-US.json`, `assets/translations/bn-BD.json`, and core theme/localization/storage/shimmer infrastructure.

---

## Prompt 2 — Run Code Generation

**Prompt:**
> build runner command chalau

**Outcome & Verification:**
- Executed `dart run build_runner build --delete-conflicting-outputs` to generate Riverpod provider code for core providers (`shared_preferences_provider.g.dart`, `theme_provider.g.dart`).

---

## Prompt 3 — Verify Starter Mock Data (`n_001`–`n_005`) & Continue Implementation

**Prompt:**
> Mock API ... { "notices": [ n_001 .. n_005 ] } ay mock data gula ki add koreco...?
> continue

**Outcome & Verification:**
- Verified that all 5 starter records (`n_001`–`n_005`) were preserved in `assets/data/notices.json` with clean Unicode Bangla text alongside 7 additional realistic fictional notices (total 12, covering `classes`, `exams`, and `general`, with both read and unread items and optional attachment links).
- Implemented Domain layer (`Notice`, `NoticeRepository`, `GetNotices`, `MarkNoticeAsRead`, `MarkNoticeAsUnread`, `MarkAllAsRead`), Data layer (`NoticeModel`, `NoticesResponseModel`, `SharedPreferencesNoticeLocalDataSource`, `NoticeMockHttpAdapter` + `NoticeMockApi`, `NoticeRepositoryImpl`), and DI wiring (`notice_di_providers.dart`).
- Implemented Riverpod `NoticeBoardNotifier` with optimistic mark-as-read, optimistic mark-all-read, atomic rollback on failure, retry actions, double-tap protection, and swipe-to-toggle with Undo.
- Discovered and fixed a Riverpod 3.x nuance via unit/widget testing: Riverpod 3 enables silent automatic retries by default, which hid one-shot load failures; explicitly configured `@Riverpod(retry: _noRetry)` on `NoticeBoardNotifier` so the Error state and manual Retry button display deterministically.
- Built the complete wireframe-aligned UI (`NoticeScreen`, `NoticeCard`, `NoticeFilterChip`, `NoticeCategoryFilter`, `NoticeUnreadBadge`, `NoticeSkeleton`, `NoticeEmptyState`, `NoticeErrorState`, `NoticeSnackbar`, `NoticeDebugSheet`), GoRouter setup, Light/Dark themes, and English/Bangla localization.
- Wrote 24 unit and widget tests covering every required scenario, verified `dart format .`, `flutter analyze` (0 issues), `flutter test` (all passing), documentation, and clean Git commit history.

---

## Prompt 4 — Diagnose & Fix Windows Cross-Drive Kotlin Incremental Cache Build Error

**Prompt:**
> `Execution failed for task ':url_launcher_android:compileDebugKotlin'` / `':shared_preferences_android:compileDebugKotlin'` ... `Could not close incremental caches` ... ata keno error ditece age banglai explain korbe tarpor edit korbe
> ha ja korar dorkar kore daw

**Outcome & Verification:**
- Diagnosed the Windows cross-drive (`C:` Pub cache plugins vs `D:` project build directory) Kotlin incremental compiler cache conflict.
- Added `kotlin.incremental=false` to `android/gradle.properties`.
- Ran `flutter clean`, `flutter pub get`, and `flutter build apk --debug` — verified `build\app\outputs\flutter-apk\app-debug.apk` compiles cleanly with exit code `0`.
