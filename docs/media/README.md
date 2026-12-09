# Screenshots & Screen Recording Guide

Store your captured screenshots and 30-second demo video in this folder (`docs/media/`).

## Recommended Filenames

1. `01_loading_skeleton.png` — 5-second skeleton loading state on launch or Retry
2. `02_notices_list_light.png` — Main notice board (Light mode, English) showing unread `"New"` cards vs faded read cards
3. `03_notice_expanded_in_place.png` — Tapped notice expanded in place with attachment chip and decremented unread badge
4. `04_save_failed_rollback.png` — Rollback snackbar (`Couldn't mark as read` + `RETRY`) triggered via Mock API Controls
5. `05_empty_unread_caught_up.png` — Unread filter empty view (`You're all caught up`)
6. `06_empty_no_notices.png` — General empty state (`No notices yet`) triggered via `Return empty list once`
7. `07_error_state.png` — Error state (`Couldn't load notices` + `Retry`) triggered via `Fail next load once`
8. `08_bangla_locale.png` — Notice board switched to Bangla (`bn-BD`)
9. `09_dark_mode.png` — Notice board in Dark mode
10. `demo_30s.mp4` — 30-second screen recording demonstrating loading, tapping to expand + optimistic read, rollback + Retry, Mark all read, Bangla toggle, Dark mode, and persistence after restart.

## Quick ADB Capture Commands (Single Phone)

Launch the app on your connected Android device:

```bash
flutter run
```

Capture a screenshot at any screen state:

```bash
adb exec-out screencap -p > docs/media/02_notices_list_light.png
```

Record a 30-second demo video directly on the phone and pull it to this folder:

```bash
adb shell screenrecord --time-limit 30 /sdcard/notice_101_demo.mp4
adb pull /sdcard/notice_101_demo.mp4 docs/media/demo_30s.mp4
adb shell rm /sdcard/notice_101_demo.mp4
```

## Triggering Every State Cleanly (No Code Changes Needed)

Tap the **tune icon** (top-right of the AppBar) or **long-press the "Notices" title** to open **Mock API Controls**:
- **5-second Loading Skeleton:** Enabled by default on launch and on Retry.
- **Error State:** Enable **Fail next load once** -> pull to refresh -> verify `Couldn't load notices` -> tap **Retry**.
- **Empty State (`No notices yet`):** Enable **Return empty list once** -> pull to refresh.
- **Rollback + Retry Snackbar:** Enable **Fail next save once** -> tap an unread notice (or tap **Mark all read**) -> verify immediate optimistic update followed by clean rollback and `RETRY` snackbar -> tap **RETRY** to watch it succeed.
- **Dark Mode & Bangla:** Toggle directly from the AppBar language pill (`EN`/`বাং`) or inside the controls sheet.
