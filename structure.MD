# 🎵 Music App – Flutter Project Structure

Ứng dụng nghe nhạc xây dựng bằng **Flutter (Dart)** với đầy đủ tính năng cơ bản và nâng cao:  
- Nghe nhạc trực tuyến qua API  
- Tải nhạc về máy (local)  
- Nghe nhạc offline  
- Đăng nhập & đồng bộ tài khoản  
- Hỗ trợ đa ngôn ngữ (i18n)  
- Giao diện hiện đại, tách module rõ ràng theo `feature-first architecture`

---

## 📁 Cấu trúc thư mục

music_app/
├─ android/
├─ ios/
├─ web/
├─ macos/
├─ windows/
├─ linux/
├─ assets/
│ ├─ images/
│ ├─ icons/
│ ├─ fonts/
│ └─ translations/ # en.arb, vi.arb, ...
├─ build_scripts/
│ ├─ flavors/
│ │ ├─ dev.json
│ │ ├─ staging.json
│ │ └─ prod.json
│ └─ generate_translations.sh
├─ test/
│ ├─ unit/
│ ├─ widget/
│ └─ integration/
├─ integration_test/
│ └─ app_test.dart
├─ pubspec.yaml
├─ analysis_options.yaml
└─ lib/
├─ main_dev.dart
├─ main_staging.dart
├─ main_prod.dart
├─ app.dart
├─ src/
│ ├─ core/
│ │ ├─ config/
│ │ ├─ constants/
│ │ ├─ errors/
│ │ ├─ routing/
│ │ ├─ theme/
│ │ ├─ utils/
│ │ └─ di/
│ ├─ localization/
│ ├─ data/
│ │ ├─ models/
│ │ ├─ dtos/
│ │ ├─ sources/
│ │ │ ├─ remote/
│ │ │ └─ local/
│ │ └─ repositories/
│ ├─ services/
│ │ ├─ audio/
│ │ ├─ download/
│ │ ├─ file_system/
│ │ ├─ network/
│ │ └─ auth/
│ ├─ features/
│ │ ├─ auth/
│ │ ├─ home/
│ │ ├─ search/
│ │ ├─ player/
│ │ ├─ downloads/
│ │ ├─ library/
│ │ ├─ settings/
│ │ └─ sync/
│ ├─ widgets/
│ └─ extensions/
└─ bootstrap/


---

## ⚙️ Chi tiết từng nhóm chức năng

### 🔸 Core
- `config/`: cấu hình môi trường, app constants  
- `constants/`: màu sắc, kích thước, text  
- `routing/`: định nghĩa route, GoRouter/AutoRoute  
- `theme/`: dark/light theme  
- `utils/`: helpers, logger, formatter  
- `di/`: quản lý dependency (get_it, Riverpod)

### 🌐 Localization
- `assets/translations/` chứa file ngôn ngữ `.arb` hoặc `.json`
- `l10n.dart` setup đa ngôn ngữ runtime
- `locale_provider.dart` lưu locale trong SharedPrefs

### 💾 Data Layer
- **models**: định nghĩa đối tượng (`Track`, `Album`, `User`…)  
- **dtos**: ánh xạ giữa JSON ↔ model  
- **sources**
  - `remote/`: gọi API (Dio, http)
  - `local/`: database (Drift/Hive), preferences  
- **repositories**: lớp trung gian gom logic, xử lý dữ liệu

### 🧩 Services
- `audio/`: điều khiển playback (`just_audio`, `audio_service`)  
- `download/`: tải nhạc nền, resume, retry  
- `file_system/`: quản lý đường dẫn, quét nhạc local  
- `auth/`: token, session, OAuth  
- `network/`: kiểm tra kết nối

### 🧱 Features
Mỗi feature có cấu trúc:

feature_name/
├─ presentation/ # UI (screens, widgets)
└─ application/ # State management (Bloc / Riverpod)


Bao gồm:
- `auth/` – đăng nhập, đăng ký, hồ sơ  
- `home/` – trang chủ, danh sách đề xuất  
- `search/` – tìm kiếm bài hát, nghệ sĩ  
- `player/` – màn hình player, mini-player  
- `downloads/` – quản lý tải xuống  
- `library/` – thư viện nhạc local  
- `settings/` – cài đặt theme, ngôn ngữ  
- `sync/` – đồng bộ playlist, history

---

## 🎧 Luồng chính trong ứng dụng

1. **Nghe trực tuyến (API)**
   - API client trong `data/sources/remote/api_client.dart`
   - Repository trung gian (`catalog_repository.dart`)  
   - UI hiển thị qua `features/home/`, `features/search/`

2. **Nghe nhạc từ local**
   - Dò nhạc offline trong `services/file_system/media_scanner.dart`  
   - Lưu vào DB, hiển thị trong `features/library/`

3. **Tải nhạc về máy**
   - `services/download/download_manager.dart` quản lý task  
   - Tiến trình tải hiển thị tại `features/downloads/`

4. **Đa ngôn ngữ**
   - `l10n.dart` + file `assets/translations/*.arb`  
   - `SettingsScreen` cho phép thay đổi ngôn ngữ runtime

5. **Đăng nhập & Đồng bộ**
   - `auth_service.dart` quản lý session  
   - `sync_api.dart` đồng bộ playlist, like, lịch sử nghe

6. **Playback nền**
   - `audio_service` chạy nền, hiển thị điều khiển ở lock screen  
   - `player_controller.dart` giữ queue, repeat, shuffle

---

## 🧠 State Management
Khuyến nghị:
- **Riverpod** cho code ngắn gọn, tách biệt dependency rõ  
  hoặc  
- **Bloc/Cubit** nếu team đã quen.

---

## 📂 Flavors
Chạy ứng dụng theo môi trường:
```bash
flutter run --target lib/main_dev.dart
flutter run --target lib/main_staging.dart
flutter run --target lib/main_prod.dart
