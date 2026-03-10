# 🔮 Tarot Checker

**Mystical Tarot Card Reading App** — Ứng dụng xem bài Tarot huyền bí với AI.

Bộ bài đầy đủ 78 lá (Major + Minor Arcana), tích hợp AI Gemini & Groq để giải bài, hỗ trợ đa ngôn ngữ (Tiếng Việt / English).

---

## ✨ Tính Năng

- 🃏 **Bộ bài 78 lá** — 22 Major Arcana + 56 Minor Arcana (4 suits × 14 cards)
- 🔄 **Xào bài** với animation shuffle
- ⏳ **Đếm ngược 30 giây** — "Hãy nghĩ đến điều bạn muốn trong đầu"
- 🎴 **Bốc bài** — Rút 3 lá ban đầu, rút thêm tối đa 12 lá tổng
- 🔮 **AI giải bài** — Tích hợp Google Gemini & Groq (Llama 3.3)
- 🔃 **Lá bài ngược** (Reversed) — Hỗ trợ upright & reversed với ý nghĩa khác nhau
- 🎯 **3 kiểu trải bài** — Quá Khứ-Hiện Tại-Tương Lai, Tình Huống-Thách Thức-Lời Khuyên, Tâm Trí-Thể Chất-Tinh Thần
- 💬 **Chọn chủ đề** — Suggestion chips + tự nhập câu hỏi
- 🌐 **Đa ngôn ngữ** — Tiếng Việt 🇻🇳 / English 🇺🇸 (chuyển đổi trong Settings)
- 📜 **Lịch sử** — Lưu 5 lần xem gần nhất
- 🎨 **Giao diện huyền bí** — Dark theme tím/vàng với hiệu ứng ngôi sao nhấp nháy

---

## 🏗️ Kiến Trúc

**MVVM + Clean Architecture** với **Provider** state management.

```
lib/
├── main.dart                              # Entry point, Provider setup
├── app.dart                               # MaterialApp, theme, localization
│
├── core/                                  # 🔧 Core utilities
│   ├── constants/
│   │   ├── app_colors.dart                # Color palette (mystical dark)
│   │   └── tarot_cards_data.dart          # 78 cards data definition
│   ├── theme/
│   │   └── app_theme.dart                 # Material3 dark theme
│   └── localization/
│       └── app_localizations.dart         # VI/EN string maps
│
├── data/                                  # 📦 Data layer
│   ├── models/
│   │   ├── tarot_card_model.dart          # Card runtime model
│   │   ├── spread_type_model.dart         # 3 spread types enum
│   │   └── reading_result_model.dart      # History session model
│   ├── repositories/
│   │   ├── tarot_repository.dart          # Deck shuffle & draw logic
│   │   └── history_repository.dart        # SharedPreferences (max 5)
│   └── services/
│       ├── ai_service.dart                # Abstract AI interface
│       ├── gemini_service.dart            # Google Gemini implementation
│       └── groq_service.dart              # Groq (Llama 3.3) implementation
│
└── presentation/                          # 🎨 Presentation layer
    ├── viewmodels/
    │   ├── tarot_viewmodel.dart           # Main reading flow state
    │   ├── settings_viewmodel.dart        # Language & AI provider
    │   └── history_viewmodel.dart         # Reading history
    ├── screens/
    │   ├── home_screen.dart               # Landing page
    │   ├── topic_selection_screen.dart     # Topic + spread selection
    │   ├── reading_screen.dart            # Full reading flow
    │   ├── settings_screen.dart           # Language & AI provider toggle
    │   └── history_screen.dart            # 5 recent readings
    └── widgets/
        ├── tarot_card_widget.dart          # Card with flip animation
        ├── shuffle_animation.dart          # Deck shuffle effect
        ├── countdown_widget.dart           # 30s circular countdown
        ├── mystic_button.dart              # Styled gradient button
        └── topic_chip_widget.dart          # Topic suggestion chip
```

---

## 🚀 Cài Đặt & Chạy

### 1. Clone & Install

```bash
git clone <repo-url>
cd Tarrot_Checker
flutter pub get
```

### 2. Setup API Key

Tạo file `.env` tại root project (hoặc chỉnh sửa file `.env` có sẵn):

```env
GEMINI_API_KEY=your_gemini_key_here
GROQ_API_KEY=your_groq_key_here
```

#### Lấy Groq API Key (Khuyên dùng — ~14,400 req/ngày miễn phí):
1. Truy cập [console.groq.com](https://console.groq.com/)
2. Đăng ký / Đăng nhập
3. Vào **API Keys** → **Create API Key**
4. Copy key và dán vào `.env`

#### Lấy Gemini API Key (~20 req/ngày miễn phí):
1. Truy cập [aistudio.google.com](https://aistudio.google.com/)
2. Đăng nhập Google
3. Nhấn **Get API Key** → **Create API Key**
4. Copy key và dán vào `.env`

### 3. Thêm hình ảnh lá bài (Tùy chọn)

Đặt 78 file PNG vào `assets/cards/` theo tên trong [CARD_ASSET_GUIDE.md](CARD_ASSET_GUIDE.md).
Nếu chưa có hình, app sẽ hiện **placeholder** với tên bài + icon suit.

### 4. Chạy

```bash
flutter run
```

---

## 📱 App Flow

```
Home Screen
  ├── 📖 Start Reading
  │     ├── Chọn chủ đề (suggestions / tự nhập)
  │     ├── Chọn kiểu trải bài (3 loại)
  │     ├── Xào bài (shuffle animation)
  │     ├── Đếm ngược 30 giây
  │     ├── Bốc 3 lá bài (flip animation)
  │     ├── AI giải bài tự động
  │     └── [Rút Tiếp] → [Check] → [Reset]
  ├── 📜 History (5 lần gần nhất)
  └── ⚙️ Settings (Ngôn ngữ + AI Provider)
```

---

## 🛠️ Tech Stack

| Component | Technology |
|---|---|
| Framework | Flutter (Dart SDK ^3.11.1) |
| State Management | Provider |
| Architecture | MVVM + Clean Architecture |
| AI - Option 1 | Groq (Llama 3.3 70B) — `http` package |
| AI - Option 2 | Google Gemini — `google_generative_ai` |
| Local Storage | SharedPreferences |
| Environment | flutter_dotenv |
| Animation | flip_card, flutter_animate |
| Localization | Custom AppLocalizations (VI/EN) |
| Platforms | Android & iOS |

---

## ⚠️ Lưu Ý

- App cần ít nhất **1 API key** (Groq hoặc Gemini) để sử dụng tính năng giải bài AI
- Groq free tier: ~14,400 requests/ngày (khuyên dùng)
- Gemini free tier: ~20 requests/ngày  
- File `.env` đã được thêm vào `.gitignore` — **không commit API key**
- Hình ảnh lá bài là tùy chọn — app hoạt động bình thường với placeholder
# tarot-checker-flutter
# tarot-checker-flutter
# tarot-checker-flutter
