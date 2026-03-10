/// Arcana type of a Tarot card.
enum ArcanaType { major, minor }

enum Suit { wands, cups, swords, pentacles }

class TarotCardData {
  final String id;
  final String name;
  final String nameVi;
  final ArcanaType arcanaType;
  final Suit? suit;
  final int number;

  const TarotCardData({
    required this.id,
    required this.name,
    required this.nameVi,
    required this.arcanaType,
    this.suit,
    required this.number,
  });

  String get assetPath => 'assets/cards/$id.png';
}

/// Complete list of all 78 Tarot cards.
const List<TarotCardData> allTarotCards = [
  // ═══════════════════════════════════════════
  // MAJOR ARCANA (22 cards)
  // ═══════════════════════════════════════════
  TarotCardData(id: 'the_fool', name: 'The Fool', nameVi: 'Kẻ Ngốc', arcanaType: ArcanaType.major, number: 0),
  TarotCardData(id: 'the_magician', name: 'The Magician', nameVi: 'Nhà Ảo Thuật', arcanaType: ArcanaType.major, number: 1),
  TarotCardData(id: 'the_high_priestess', name: 'The High Priestess', nameVi: 'Nữ Tư Tế', arcanaType: ArcanaType.major, number: 2),
  TarotCardData(id: 'the_empress', name: 'The Empress', nameVi: 'Nữ Hoàng', arcanaType: ArcanaType.major, number: 3),
  TarotCardData(id: 'the_emperor', name: 'The Emperor', nameVi: 'Hoàng Đế', arcanaType: ArcanaType.major, number: 4),
  TarotCardData(id: 'the_hierophant', name: 'The Hierophant', nameVi: 'Giáo Hoàng', arcanaType: ArcanaType.major, number: 5),
  TarotCardData(id: 'the_lovers', name: 'The Lovers', nameVi: 'Đôi Tình Nhân', arcanaType: ArcanaType.major, number: 6),
  TarotCardData(id: 'the_chariot', name: 'The Chariot', nameVi: 'Cỗ Xe', arcanaType: ArcanaType.major, number: 7),
  TarotCardData(id: 'strength', name: 'Strength', nameVi: 'Sức Mạnh', arcanaType: ArcanaType.major, number: 8),
  TarotCardData(id: 'the_hermit', name: 'The Hermit', nameVi: 'Ẩn Sĩ', arcanaType: ArcanaType.major, number: 9),
  TarotCardData(id: 'wheel_of_fortune', name: 'Wheel of Fortune', nameVi: 'Vòng Quay Vận Mệnh', arcanaType: ArcanaType.major, number: 10),
  TarotCardData(id: 'justice', name: 'Justice', nameVi: 'Công Lý', arcanaType: ArcanaType.major, number: 11),
  TarotCardData(id: 'the_hanged_man', name: 'The Hanged Man', nameVi: 'Kẻ Bị Treo', arcanaType: ArcanaType.major, number: 12),
  TarotCardData(id: 'death', name: 'Death', nameVi: 'Thần Chết', arcanaType: ArcanaType.major, number: 13),
  TarotCardData(id: 'temperance', name: 'Temperance', nameVi: 'Tiết Chế', arcanaType: ArcanaType.major, number: 14),
  TarotCardData(id: 'the_devil', name: 'The Devil', nameVi: 'Ác Quỷ', arcanaType: ArcanaType.major, number: 15),
  TarotCardData(id: 'the_tower', name: 'The Tower', nameVi: 'Tháp', arcanaType: ArcanaType.major, number: 16),
  TarotCardData(id: 'the_star', name: 'The Star', nameVi: 'Ngôi Sao', arcanaType: ArcanaType.major, number: 17),
  TarotCardData(id: 'the_moon', name: 'The Moon', nameVi: 'Mặt Trăng', arcanaType: ArcanaType.major, number: 18),
  TarotCardData(id: 'the_sun', name: 'The Sun', nameVi: 'Mặt Trời', arcanaType: ArcanaType.major, number: 19),
  TarotCardData(id: 'judgement', name: 'Judgement', nameVi: 'Phán Xét', arcanaType: ArcanaType.major, number: 20),
  TarotCardData(id: 'the_world', name: 'The World', nameVi: 'Thế Giới', arcanaType: ArcanaType.major, number: 21),

  // ═══════════════════════════════════════════
  // MINOR ARCANA - WANDS (14 cards)
  // ═══════════════════════════════════════════
  TarotCardData(id: 'ace_of_wands', name: 'Ace of Wands', nameVi: 'Át Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 1),
  TarotCardData(id: 'two_of_wands', name: 'Two of Wands', nameVi: 'Hai Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 2),
  TarotCardData(id: 'three_of_wands', name: 'Three of Wands', nameVi: 'Ba Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 3),
  TarotCardData(id: 'four_of_wands', name: 'Four of Wands', nameVi: 'Bốn Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 4),
  TarotCardData(id: 'five_of_wands', name: 'Five of Wands', nameVi: 'Năm Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 5),
  TarotCardData(id: 'six_of_wands', name: 'Six of Wands', nameVi: 'Sáu Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 6),
  TarotCardData(id: 'seven_of_wands', name: 'Seven of Wands', nameVi: 'Bảy Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 7),
  TarotCardData(id: 'eight_of_wands', name: 'Eight of Wands', nameVi: 'Tám Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 8),
  TarotCardData(id: 'nine_of_wands', name: 'Nine of Wands', nameVi: 'Chín Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 9),
  TarotCardData(id: 'ten_of_wands', name: 'Ten of Wands', nameVi: 'Mười Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 10),
  TarotCardData(id: 'page_of_wands', name: 'Page of Wands', nameVi: 'Thị Đồng Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 11),
  TarotCardData(id: 'knight_of_wands', name: 'Knight of Wands', nameVi: 'Hiệp Sĩ Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 12),
  TarotCardData(id: 'queen_of_wands', name: 'Queen of Wands', nameVi: 'Nữ Hoàng Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 13),
  TarotCardData(id: 'king_of_wands', name: 'King of Wands', nameVi: 'Vua Gậy', arcanaType: ArcanaType.minor, suit: Suit.wands, number: 14),

  // ═══════════════════════════════════════════
  // MINOR ARCANA - CUPS (14 cards)
  // ═══════════════════════════════════════════
  TarotCardData(id: 'ace_of_cups', name: 'Ace of Cups', nameVi: 'Át Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 1),
  TarotCardData(id: 'two_of_cups', name: 'Two of Cups', nameVi: 'Hai Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 2),
  TarotCardData(id: 'three_of_cups', name: 'Three of Cups', nameVi: 'Ba Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 3),
  TarotCardData(id: 'four_of_cups', name: 'Four of Cups', nameVi: 'Bốn Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 4),
  TarotCardData(id: 'five_of_cups', name: 'Five of Cups', nameVi: 'Năm Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 5),
  TarotCardData(id: 'six_of_cups', name: 'Six of Cups', nameVi: 'Sáu Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 6),
  TarotCardData(id: 'seven_of_cups', name: 'Seven of Cups', nameVi: 'Bảy Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 7),
  TarotCardData(id: 'eight_of_cups', name: 'Eight of Cups', nameVi: 'Tám Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 8),
  TarotCardData(id: 'nine_of_cups', name: 'Nine of Cups', nameVi: 'Chín Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 9),
  TarotCardData(id: 'ten_of_cups', name: 'Ten of Cups', nameVi: 'Mười Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 10),
  TarotCardData(id: 'page_of_cups', name: 'Page of Cups', nameVi: 'Thị Đồng Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 11),
  TarotCardData(id: 'knight_of_cups', name: 'Knight of Cups', nameVi: 'Hiệp Sĩ Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 12),
  TarotCardData(id: 'queen_of_cups', name: 'Queen of Cups', nameVi: 'Nữ Hoàng Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 13),
  TarotCardData(id: 'king_of_cups', name: 'King of Cups', nameVi: 'Vua Cốc', arcanaType: ArcanaType.minor, suit: Suit.cups, number: 14),

  // ═══════════════════════════════════════════
  // MINOR ARCANA - SWORDS (14 cards)
  // ═══════════════════════════════════════════
  TarotCardData(id: 'ace_of_swords', name: 'Ace of Swords', nameVi: 'Át Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 1),
  TarotCardData(id: 'two_of_swords', name: 'Two of Swords', nameVi: 'Hai Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 2),
  TarotCardData(id: 'three_of_swords', name: 'Three of Swords', nameVi: 'Ba Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 3),
  TarotCardData(id: 'four_of_swords', name: 'Four of Swords', nameVi: 'Bốn Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 4),
  TarotCardData(id: 'five_of_swords', name: 'Five of Swords', nameVi: 'Năm Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 5),
  TarotCardData(id: 'six_of_swords', name: 'Six of Swords', nameVi: 'Sáu Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 6),
  TarotCardData(id: 'seven_of_swords', name: 'Seven of Swords', nameVi: 'Bảy Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 7),
  TarotCardData(id: 'eight_of_swords', name: 'Eight of Swords', nameVi: 'Tám Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 8),
  TarotCardData(id: 'nine_of_swords', name: 'Nine of Swords', nameVi: 'Chín Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 9),
  TarotCardData(id: 'ten_of_swords', name: 'Ten of Swords', nameVi: 'Mười Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 10),
  TarotCardData(id: 'page_of_swords', name: 'Page of Swords', nameVi: 'Thị Đồng Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 11),
  TarotCardData(id: 'knight_of_swords', name: 'Knight of Swords', nameVi: 'Hiệp Sĩ Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 12),
  TarotCardData(id: 'queen_of_swords', name: 'Queen of Swords', nameVi: 'Nữ Hoàng Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 13),
  TarotCardData(id: 'king_of_swords', name: 'King of Swords', nameVi: 'Vua Kiếm', arcanaType: ArcanaType.minor, suit: Suit.swords, number: 14),

  // ═══════════════════════════════════════════
  // MINOR ARCANA - PENTACLES (14 cards)
  // ═══════════════════════════════════════════
  TarotCardData(id: 'ace_of_pentacles', name: 'Ace of Pentacles', nameVi: 'Át Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 1),
  TarotCardData(id: 'two_of_pentacles', name: 'Two of Pentacles', nameVi: 'Hai Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 2),
  TarotCardData(id: 'three_of_pentacles', name: 'Three of Pentacles', nameVi: 'Ba Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 3),
  TarotCardData(id: 'four_of_pentacles', name: 'Four of Pentacles', nameVi: 'Bốn Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 4),
  TarotCardData(id: 'five_of_pentacles', name: 'Five of Pentacles', nameVi: 'Năm Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 5),
  TarotCardData(id: 'six_of_pentacles', name: 'Six of Pentacles', nameVi: 'Sáu Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 6),
  TarotCardData(id: 'seven_of_pentacles', name: 'Seven of Pentacles', nameVi: 'Bảy Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 7),
  TarotCardData(id: 'eight_of_pentacles', name: 'Eight of Pentacles', nameVi: 'Tám Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 8),
  TarotCardData(id: 'nine_of_pentacles', name: 'Nine of Pentacles', nameVi: 'Chín Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 9),
  TarotCardData(id: 'ten_of_pentacles', name: 'Ten of Pentacles', nameVi: 'Mười Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 10),
  TarotCardData(id: 'page_of_pentacles', name: 'Page of Pentacles', nameVi: 'Thị Đồng Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 11),
  TarotCardData(id: 'knight_of_pentacles', name: 'Knight of Pentacles', nameVi: 'Hiệp Sĩ Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 12),
  TarotCardData(id: 'queen_of_pentacles', name: 'Queen of Pentacles', nameVi: 'Nữ Hoàng Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 13),
  TarotCardData(id: 'king_of_pentacles', name: 'King of Pentacles', nameVi: 'Vua Tiền', arcanaType: ArcanaType.minor, suit: Suit.pentacles, number: 14),
];
