# Assingment Ten Minutes — Notice 101

A clean, modular single-screen **Notices** board built with Flutter, Riverpod codegen, Freezed, GoRouter, Dio Mock Adapter, Easy Localization (English & Bangla), and Light/Dark theme support.

---

## How to Run

### Prerequisites
- Flutter stable (`3.41.x`) / Dart `^3.11.0`

### Steps
```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Freezed, JSON, and Riverpod files
dart run build_runner build --delete-conflicting-outputs

# 3. Run the app (launches directly on Notices screen)
flutter run

# 4. Run static analysis & tests
flutter analyze
flutter test
```

---

## Feature Architecture

Strict Clean Architecture separation under `lib/features/notices/`:

```text
lib/features/notices/
├── data/
│   ├── datasources/
│   │   └── notice_mock_dio_adapter.dart   # Dio HttpClientAdapter (5s load delay, SharedPreferences persistence)
│   ├── models/
│   │   ├── notice_dto.dart                # @freezed + json_serializable DTOs
│   │   └── notice_read_response_dto.dart  # @freezed POST read / read-all DTOs
│   └── repositories/
│       └── notice_repository_impl.dart    # Concrete repository using Dio + Mock Adapter
├── domain/
│   ├── entities/
│   │   ├── notice_category.dart           # Pure Dart category enum
│   │   ├── notice_entity.dart             # @freezed domain entities
│   │   └── notice_filter.dart             # Pure Dart filter enum
│   └── repositories/
│       └── notice_repository.dart         # Abstract domain contract
└── presentation/
    ├── providers/
    │   ├── notice_repository_provider.dart # @riverpod DI hook (overridden in main_app_entry.dart)
    │   ├── notices_notifier.dart           # @riverpod Notifier (optimistic read, rollback, double-tap guard)
    │   └── notices_state.dart              # @freezed presentation state
    ├── screens/
    │   └── notices_screen.dart             # Concise root screen (<= 10 lines build, never imports data/)
    ├── utils/
    │   ├── notice_category_ui_extension.dart
    │   └── notice_snackbar_helper.dart
    └── widgets/                            # Single-responsibility modular *_widget.dart files
```

---

## Verifying All Required States

| State | How to Verify |
|---|---|
| **Loading State (5s skeleton)** | Launch the app or pull-to-refresh — `NoticeMockDioAdapter` waits 5 seconds while rendering 6 shimmer skeleton cards (`NoticeSkeletonListWidget`). |
| **Empty State (No notices yet)** | Comment out the `'notices'` line inside `NoticeMockDioAdapter._handleGetNotices` (`lib/features/notices/data/datasources/notice_mock_dio_adapter.dart`) and pass `const []`. |
| **Empty Unread State** | Tap **Mark all read**, then switch to the **Unread** chip to see *"You're all caught up"*. |
| **Error State + Retry** | Turn off device internet (or long-press the **Notices** title → enable **Fail next load once** and pull to refresh), then reconnect and tap **Retry**. |
| **Optimistic Rollback + Snackbar** | Long-press the **Notices** title → enable **Fail next save once (rollback)** → tap an unread notice or **Mark all read**. The item rolls back to unread and shows *"Couldn't mark as read"* with a working **RETRY** button. |
| **Persistence Across Restart** | Mark one or more notices read, kill and relaunch the app — read state persists via `SharedPreferences`. |
| **Bangla / English & Dark / Light** | Long-press the **Notices** title to toggle **Bangla language (বাংলা)** and **Dark mode** live. |

---

## Key Decisions

1. **Dio `HttpClientAdapter` Mock**: Implementing `HttpClientAdapter` directly on a dedicated `Dio` instance exercises the real Dio pipeline (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`) without external servers or API keys.
2. **Strict Layer Isolation**: `presentation/` depends only on `domain/`; `NoticeRepositoryImpl` is injected exclusively at the composition root (`main_app_entry.dart`).
3. **Optimistic Updates with Double-Tap Protection**: Opening an unread notice immediately expands it in place and marks it read while decrementing the Unread chip count badge. Concurrent taps on the same notice or **Mark all read** are guarded by in-flight tracking, and failed saves roll back cleanly with a **RETRY** snackbar.
4. **Theme Extension (`NoticeThemeExtension`)**: All palette colors (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) and layout spacing/radius tokens live in a `ThemeExtension` supporting both Light and Dark themes.
5. **Localization (`easy_localization`)**: All UI strings live in `assets/translations/en.json` and `assets/translations/bn.json`; notice titles and bodies dynamically switch using `title_en`/`title_bn` and `body_en`/`body_bn`.

---

## What Was Cut & Future Improvements

- **Cut**: Swipe-to-mark read/unread with undo and attachment link chips (optional bonus items) to keep the core notice workflow rock-solid and clean.
- **With More Time**:
  - Add swipe actions (`Dismissible`) with undo snackbar for read/unread toggling.
  - Support rich attachment chips and deep-link routing to a specific notice ID via `go_router`.
  - Add golden tests covering Light/Dark modes and EN/BN layouts.

---

## AI Usage Log (All Prompts)

1. `"ai ta pakege name all chage kore deo oi screen gula design kore deo amon kore diba profational vabe design kore diba proti screen a jeno 10 ar besi code na thak ekta mathod a strac korba sob gula alada file alada widget kore diba profational vabe design kore deo"` (+ Notices wireframe screenshot)
2. `"bane dei assingment_ten_minutes ami ai screen ta dichi oi tai hobe app run sathe sathe oi tai hobe]"`
3. `"#0891B2 #E6F6FA #0F2530 #E5484D ai color gula app color ar moddhe rakhe sob jaygay call hobe"`
4. `"same kore deo jei ta widget oi gular ses widget likhe diba"` (+ Expanded Notice wireframe screenshot)
5. `"oi ta thik same vabe design kore deo"` (+ Unread Notices wireframe screenshot)
6. `"Launching lib\main.dart on sdk gphone16k x86 64 in debug mode... package identifier or launch activity not found..."` (Android Gradle namespace & AGP 9 build fix)
7. `"oi snack bar ta deo kothao click korle deo"` (+ Save Failed Rollback Snackbar wireframe screenshot)
8. `"ai iffect kore deo"` (+ Skeleton Shimmer Loading wireframe screenshot)
9. *(Empty State wireframe screenshot — "No notices yet")*
10. *(Error State wireframe screenshot — "Couldn't load notices" + Retry)*
11. *(Starter JSON payload `n_001`–`n_005`)* `"ai tar ekta sundor model create kore deo model ar moddhe notice_model"`
12. `"GET /notices 200 with { server_time, notices: [...] } All notices"`
13. `"ai khane tmi abar static dicho kn oi model create kortebolchi"` (Removed hardcoded Dart seed file)
14. `"GET /notices?filter=unread 200 with the same shape Only notices with is_read: false"`
15. `"POST /notices/{id}/read 200 with { id, is_read: true } Marks one notice as read / POST /notices/read-all 200 with { updated: <count> } Marks all notices as read"`
16. *(Dio TLS handshake error log + full Notice 101 brief)* `"ai khane to base urls nai ai jonno oi oi error ase naki thak bosai deo"`
17. `"ai ki instraction oi rokomi ache naki"` (Honest compliance audit against the Notice 101 brief)
18. `"ok deo clean kore"` (Full clean migration to `features/notices/{data,domain,presentation}`, `riverpod_annotation`, `freezed`, `easy_localization` EN/BN, Light/Dark `NoticeThemeExtension`, and updated `README.md`)
