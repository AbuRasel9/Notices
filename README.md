# Notice 101

A clean, calm, student-friendly school notice board built with **Flutter** and **Dart 3** for the **10 Minute School — Junior Product Engineer (Flutter)** technical assessment.

Students can scan notices at a glance, distinguish unread announcements without relying on color alone, tap any notice to expand it in place and mark it read immediately with optimistic UI updates, recover cleanly from simulated network failures via automatic rollback and retry, switch seamlessly between **English** and **Bangla**, and use both **Light** and **Dark** themes.

---

## Features

### Mandatory Features
- **Single-Screen Notice Board:** AppBar with `"Notices"` title, live unread count pill badge, `"Mark all read"` action, filter bar (`All`, `Unread`, plus category filters), scrollable list, and pull-to-refresh.
- **Clear Read vs Unread Hierarchy (Accessible without Color Alone):** Unread notices display a left accent bar, soft `#E6F6FA` tinted container, crisp border, bold title typography, and a `"New"` pill badge. Read notices gently fade back with regular weight and neutral surface styling.
- **In-Place Notice Expansion:** Tapping a notice expands it smoothly inline (no separate detail screen) to reveal the full localized body text. Tapping an unread notice immediately marks it read and decrements the unread count.
- **Optimistic Updates, Rollback & Retry:** Both single-notice read operations and `"Mark all read"` update the UI immediately, roll back cleanly if the mock save fails, and surface a friendly localized floating snackbar with a working `RETRY` action (never raw exception strings).
- **Double-Tap & Concurrency Protection:** In-flight per-notice locks (`pendingNoticeIds`) and a bulk-save guard (`isMarkingAllRead`) block duplicate taps and conflicting operations.
- **Loading, Empty & Error States:**
  - **Loading:** Shimmering skeleton card placeholders matching card geometry (zero layout jump) displayed during the configured 5-second loading delay.
  - **Empty:** `"No notices yet"` / `"New notices from your school show up here"` when the list is empty, and `"You're all caught up"` on an empty `Unread` filter.
  - **Error:** `"Couldn't load notices"` / `"Check your connection and try again."` with a working `Retry` button.
- **Dio Mock API (In-Memory State):** Custom Dio `HttpClientAdapter` implementing all required endpoints (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`, plus `POST /notices/{id}/unread` for swipe-to-unread).
- **Deterministic Debug Controls:** Unobtrusive **Mock API Controls** bottom sheet (accessible via the top-right tune icon or long-pressing `"Notices"`) with one-shot toggles that automatically reset after firing once: *Fail next load once*, *Fail next save once*, *Return empty list once*, *5s vs 0.5s load delay*, and *Reset all read states*.
- **Persistent Local Storage:** `SharedPreferences` stores read-state overrides (`noticeId -> isRead`) synchronized with the mock API so read/unread states survive app restarts and recover safely from missing or corrupted data.
- **English & Bangla Localization:** Full UI, category labels, snackbar messages, numerals/times, and notice titles/bodies localized via `easy_localization`.
- **Light & Dark Mode:** Theme-driven palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) using Material 3 `ColorScheme` and a custom `NoticeThemeColors` `ThemeExtension`.

### Bonus Features Implemented
1. **Category Filter Chips:** Filter notices by `Classes`, `Exams`, or `General` alongside `All` / `Unread`.
2. **Swipe to Mark Read / Unread:** Horizontal swipe on any notice card toggles its read state optimistically with smooth snap-back.
3. **Undo After Swipe:** Swiping emits a localized snackbar with a working `UNDO` action.
4. **Attachment Chip:** Notices with an attachment link display a tappable attachment chip inside the expanded body that opens the URL via `url_launcher`.

---

## Technology Stack

| Layer | Package |
| --- | --- |
| Framework & Language | Flutter (stable), Dart 3 |
| State Management & DI | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` |
| Navigation | `go_router` |
| Networking (Mock) | `dio` (with custom `HttpClientAdapter`) |
| Immutable Models & JSON | `freezed`, `freezed_annotation`, `json_annotation`, `json_serializable` |
| Localization | `easy_localization` (`en-US`, `bn-BD`) |
| Local Persistence | `shared_preferences` |
| Attachment Links | `url_launcher` |
| Code Generation | `build_runner` |

---

## Architecture Explanation

The project follows **Clean Architecture** organized by feature with strict dependency boundaries:

- **Domain Layer (`features/notices/domain/`):** Pure Dart entities (`Notice`, `NoticeCategory`, `NoticeReadFilter`), repository contract (`NoticeRepository`), and use cases (`GetNotices`, `MarkNoticeAsRead`, `MarkNoticeAsUnread`, `MarkAllAsRead`). Depends on nothing in `data/` or `presentation/`.
- **Data Layer (`features/notices/data/`):** Freezed/JSON DTOs (`NoticeModel`, `NoticesResponseModel`), `NoticeMockHttpAdapter` + `NoticeMockApi`, `SharedPreferencesNoticeLocalDataSource`, and `NoticeRepositoryImpl`. Synchronizes in-memory mock state with `SharedPreferences`.
- **Presentation Layer (`features/notices/presentation/`):** Riverpod `NoticeBoardNotifier` (`AsyncNotifier`) and focused UI widgets. Presentation screens **never import the data layer**; all dependencies are injected via domain contracts wired in `lib/app/di/notice_di_providers.dart`.
- **Core (`lib/core/`):** Centralized constants, failure types, theme tokens (`AppColors`, `NoticeThemeColors`, `AppSpacing`, `AppTextStyles`, `AppTheme`), localization helpers, time formatting, and reusable shimmer widgets.

---

## Folder Structure

```text
lib/
  main.dart
  app/
    app.dart
    di/
      notice_di_providers.dart
    router/
      app_router.dart
  core/
    constants/
      app_constants.dart
    errors/
      failures.dart
    localization/
      app_locales.dart
    network/
      mock_api_debug_config.dart
    storage/
      shared_preferences_provider.dart
    theme/
      app_colors.dart
      app_spacing.dart
      app_text_styles.dart
      app_theme.dart
      theme_provider.dart
    utils/
      time_formatter.dart
    widgets/
      shimmer_box.dart
  features/
    notices/
      data/
        datasources/
          notice_local_data_source.dart
          notice_mock_api.dart
        models/
          notice_model.dart
        repositories/
          notice_repository_impl.dart
      domain/
        entities/
          notice.dart
        repositories/
          notice_repository.dart
        usecases/
          get_notices.dart
          mark_all_as_read.dart
          mark_notice_as_read.dart
      presentation/
        providers/
          notice_provider.dart
        screens/
          notice_screen.dart
        widgets/
          notice_card.dart
          notice_category_filter.dart
          notice_debug_sheet.dart
          notice_empty_state.dart
          notice_error_state.dart
          notice_filter_chip.dart
          notice_skeleton.dart
          notice_snackbar.dart
          notice_unread_badge.dart
assets/
  data/
    notices.json
  translations/
    en-US.json
    bn-BD.json
  images/
docs/
  AI_USAGE_LOG.md
  media/
    README.md
test/
  core/
    time_formatter_test.dart
  features/
    notices/
      data/
        notice_repository_test.dart
      presentation/
        notice_board_notifier_test.dart
        notice_screen_widget_test.dart
  widget_test.dart
```

---

## Installation & Setup

### Prerequisites
- Flutter SDK (latest stable, Dart 3+)
- An Android/iOS simulator or physical device

### Install Dependencies
```bash
flutter pub get
```

### Run Code Generation
```bash
dart run build_runner build --delete-conflicting-outputs
```
*(Note: On `build_runner` 2.17+, `dart run build_runner build` handles conflicting outputs automatically.)*

### Run the Application
```bash
flutter run
```

### Run Static Analysis, Formatting & Tests
```bash
dart format .
flutter analyze
flutter test
```

---

## Mock API Design

`NoticeMockApi` uses a real `Dio` instance backed by `NoticeMockHttpAdapter` (`HttpClientAdapter`). No external backend or API keys are used.

| Endpoint | Status | Response Shape | Behavior |
| --- | --- | --- | --- |
| `GET /notices` | `200` | `{ "server_time": "...", "notices": [...] }` | Returns all 12 notices with live in-memory read states |
| `GET /notices?filter=unread` | `200` | `{ "server_time": "...", "notices": [...] }` | Returns only notices where `is_read == false` |
| `POST /notices/{id}/read` | `200` | `{ "id": "...", "is_read": true }` | Marks one notice as read in memory |
| `POST /notices/{id}/unread` | `200` | `{ "id": "...", "is_read": false }` | Marks one notice as unread (bonus swipe + undo) |
| `POST /notices/read-all` | `200` | `{ "updated": <count> }` | Marks all unread notices as read |

On first initialization, the adapter seeds from `assets/data/notices.json` (preserving the 5 brief starter notices `n_001`–`n_005` plus 7 additional realistic fictional notices) and merges persisted `SharedPreferences` read overrides so both layers stay synchronized across restarts.

---

## Optimistic Update & Rollback Strategy

1. **Snapshot:** Before any read/unread mutation, `NoticeBoardNotifier` captures the previous `isRead` flag (for single updates) or the full `id -> isRead` map (for `"Mark all read"`).
2. **Immediate UI Update + Concurrency Lock:** State transitions synchronously so the `"New"` badge disappears, card styling softens, and unread count decrements on the very first frame. The affected ID is added to `pendingNoticeIds` (or `isMarkingAllRead = true`) to block duplicate taps.
3. **Commit or Rollback:**
   - **Success:** `NoticeRepositoryImpl` writes the new state to `SharedPreferences` only after the mock API returns `200`.
   - **Failure:** Only the failed notice's state (or full snapshot for mark-all) is restored, unread count returns immediately, pending lock clears, and a one-shot `NoticeFeedbackEvent` triggers a localized snackbar with a `RETRY` action.
4. **Riverpod 3 Auto-Retry Guard:** Riverpod 3 enables silent automatic retries by default on `AsyncNotifier`. `NoticeBoardNotifier` explicitly sets `@Riverpod(retry: _noRetry)` so load failures deterministically display the Error state with a manual `Retry` button instead of silently swallowing one-shot simulated failures.

---

## Localization

- Managed with `easy_localization` using `assets/translations/en-US.json` and `assets/translations/bn-BD.json`.
- Zero hardcoded user-facing strings in widgets.
- One-tap language pill (`EN` / `বাং`) in the AppBar (and inside the Controls sheet) switches UI strings, category labels, snackbar messages, notice titles/bodies (`title_en`/`title_bn`, `body_en`/`body_bn`), attachment labels, and localized numerals (`12` vs `১২`).

---

## Key Technical Decisions

1. **Resolving the 5-Second vs 0.5-Second Mock Delay Conflict:**
   The brief's *States* and *Must have* sections explicitly require a **5-second loading delay** to visually verify skeleton placeholders, whereas the *Mock API* section mentions *"about half a second"*. To honor the explicit verification requirement out of the box, `AppConstants.defaultLoadDelay` defaults to **5 seconds**, while the developer **Mock API Controls** sheet includes a toggle to switch to **0.5 seconds** for rapid testing.
2. **Storing `Map<String, bool>` Overrides in `SharedPreferences`:**
   Persisting explicit boolean overrides per notice ID (rather than only a set of read IDs) ensures that both marking originally-unread notices as read *and* swiping originally-read notices back to unread survive app restarts cleanly.
3. **Keeping an Expanded Unread Notice Visible on the `Unread` Tab:**
   If a student taps an unread notice while viewing the `Unread` filter, the unread count decrements immediately, while the tapped card remains visible until collapsed so the student is not cut off mid-reading.
4. **Riverpod 3 Explicit `_noRetry` Policy:**
   Disabled Riverpod 3's default silent background retry on `NoticeBoardNotifier` so one-shot simulated network errors reliably surface the Error screen and test the manual `Retry` flow.

---

## What Was Intentionally Cut

- **Remote Push Notifications & Real Backend:** Excluded per brief (*mock data only, no real API keys*).
- **Separate Notice Detail Route:** Explicitly excluded per brief (*"Tapping a notice expands it in place to show the full text. There is no separate detail screen."*).
- **Rich Search Bar & Pagination:** Out of scope for a 12-item single-screen notice board; prioritized rock-solid optimistic state, rollback, localization, and test coverage instead.

---

## What Could Be Improved With More Time

- **Animated List Transitions:** Add `AnimatedList` / implicit reordering animations when items enter or leave the `Unread` filter.
- **Offline Sync Queue:** Queue failed read mutations in persistent storage (e.g., Drift/SQLite) and automatically replay them when connectivity resumes using `connectivity_plus`.
- **Golden Tests & CI Pipeline:** Add golden screenshot regression tests for Light/Dark and EN/BN layouts and a GitHub Actions workflow running `dart format --set-exit-if-changed`, `flutter analyze`, and `flutter test --coverage`.
- **Relative Date Grouping:** Group notices under localized date headers (*Today*, *Yesterday*, *Earlier this week*) when full ISO timestamps are served by a real backend.

---

## Screenshots & 30-Second Screen Recording

See [`docs/media/README.md`](docs/media/README.md) for the organized asset checklist and ready-to-run `adb` commands to capture screenshots of every state and a genuine 30-second demo recording on one device.

---

## AI Usage Log

Every prompt used during development is documented chronologically in [`docs/AI_USAGE_LOG.md`](docs/AI_USAGE_LOG.md).
