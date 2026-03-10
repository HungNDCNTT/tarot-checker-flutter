import 'package:flutter/material.dart';

/// Simple localization system supporting Vietnamese and English.
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String get code => locale.languageCode;
  bool get isVi => locale.languageCode == 'vi';

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // App
      'app_title': 'Tarot Checker',
      'app_subtitle': 'Mystical Card Reading',

      // Home
      'start_reading': 'Start Reading',
      'history': 'History',
      'settings': 'Settings',
      'welcome_message': 'Welcome to the mystical world of Tarot',

      // Topic Selection
      'choose_topic': 'Choose Your Topic',
      'enter_topic_hint': 'Enter your question or topic...',
      'topic_love': 'Love',
      'topic_career': 'Career',
      'topic_finance': 'Finance',
      'topic_education': 'Education',
      'topic_health': 'Health',
      'topic_general': 'General',
      'choose_spread': 'Choose Spread Type',
      'continue_btn': 'Continue',

      // Reading
      'think_message': 'Focus your mind on your question...',
      'countdown_title': 'Concentrate',
      'draw_card': 'Draw a Card',
      'draw_more': 'Draw More',
      'check_reading': 'Check',
      'reset': 'Reset',
      'cards_drawn': 'Cards Drawn',
      'ai_reading': 'AI Reading',
      'loading_ai': 'The spirits are interpreting your cards...',
      'max_cards_reached': 'Maximum 12 cards reached',
      'tap_to_draw': 'Tap the deck to draw a card',
      'shuffling': 'Shuffling the deck...',
      'card_of': 'of',
      'upright': 'Upright',
      'reversed': 'Reversed',

      // History
      'no_history': 'No readings yet',
      'reading_history': 'Reading History',
      'clear_history': 'Clear All',
      'cards': 'cards',

      // Settings
      'language': 'Language',
      'vietnamese': 'Tiếng Việt',
      'english': 'English',
      'about': 'About',
      'about_desc':
          'Tarot Checker uses AI to provide insightful Tarot readings. '
              'This app is for entertainment purposes only.',

      // Spread Types
      'past_present_future': 'Past - Present - Future',
      'situation_challenge_advice': 'Situation - Challenge - Advice',
      'mind_body_spirit': 'Mind - Body - Spirit',

      // AI Provider
      'ai_provider': 'AI Provider',
      'groq_desc': '~14,400 free requests/day — Recommended',
      'gemini_desc': '~20 free requests/day',
      'api_key_setup': 'API Key Setup',
      'recommended': 'Recommended',
      'groq_setup': '1. Visit console.groq.com\n2. Sign up / Sign in\n3. Go to API Keys → Create\n4. Paste in .env file:\n   GROQ_API_KEY=your_key',
      'gemini_setup': '1. Visit aistudio.google.com\n2. Sign in with Google\n3. Click "Get API Key" → "Create"\n4. Paste in .env file:\n   GEMINI_API_KEY=your_key',
    },
    'vi': {
      // App
      'app_title': 'Tarot Checker',
      'app_subtitle': 'Xem Bài Tarot Huyền Bí',

      // Home
      'start_reading': 'Bắt Đầu Xem Bài',
      'history': 'Lịch Sử',
      'settings': 'Cài Đặt',
      'welcome_message': 'Chào mừng đến với thế giới huyền bí của Tarot',

      // Topic Selection
      'choose_topic': 'Chọn Chủ Đề',
      'enter_topic_hint': 'Nhập câu hỏi hoặc chủ đề...',
      'topic_love': 'Tình Yêu',
      'topic_career': 'Sự Nghiệp',
      'topic_finance': 'Tài Chính',
      'topic_education': 'Học Vấn',
      'topic_health': 'Sức Khỏe',
      'topic_general': 'Tổng Quát',
      'choose_spread': 'Chọn Kiểu Trải Bài',
      'continue_btn': 'Tiếp Tục',

      // Reading
      'think_message': 'Hãy nghĩ đến điều bạn muốn trong đầu...',
      'countdown_title': 'Tập Trung',
      'draw_card': 'Bốc Bài',
      'draw_more': 'Rút Tiếp',
      'check_reading': 'Check',
      'reset': 'Reset',
      'cards_drawn': 'Bài Đã Rút',
      'ai_reading': 'Giải Bài AI',
      'loading_ai': 'Các vị thần đang giải mã lá bài của bạn...',
      'max_cards_reached': 'Đã đạt tối đa 12 lá bài',
      'tap_to_draw': 'Chạm vào bộ bài để rút',
      'shuffling': 'Đang xào bài...',
      'card_of': 'của',
      'upright': 'Xuôi',
      'reversed': 'Ngược',

      // History
      'no_history': 'Chưa có lịch sử xem bài',
      'reading_history': 'Lịch Sử Xem Bài',
      'clear_history': 'Xóa Tất Cả',
      'cards': 'lá bài',

      // Settings
      'language': 'Ngôn Ngữ',
      'vietnamese': 'Tiếng Việt',
      'english': 'English',
      'about': 'Giới Thiệu',
      'about_desc':
          'Tarot Checker sử dụng AI để đưa ra kết quả xem bài Tarot sâu sắc. '
              'Ứng dụng này chỉ mang tính giải trí.',

      // Spread Types
      'past_present_future': 'Quá Khứ - Hiện Tại - Tương Lai',
      'situation_challenge_advice': 'Tình Huống - Thách Thức - Lời Khuyên',
      'mind_body_spirit': 'Tâm Trí - Thể Chất - Tinh Thần',

      // AI Provider
      'ai_provider': 'Nhà Cung Cấp AI',
      'groq_desc': '~14.400 lượt miễn phí/ngày — Khuyên dùng',
      'gemini_desc': '~20 lượt miễn phí/ngày',
      'api_key_setup': 'Cài Đặt API Key',
      'recommended': 'Khuyên dùng',
      'groq_setup': '1. Truy cập console.groq.com\n2. Đăng ký / Đăng nhập\n3. Vào API Keys → Create\n4. Dán vào file .env:\n   GROQ_API_KEY=your_key',
      'gemini_setup': '1. Truy cập aistudio.google.com\n2. Đăng nhập Google\n3. Nhấn "Get API Key" → "Create"\n4. Dán vào file .env:\n   GEMINI_API_KEY=your_key',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'vi'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
