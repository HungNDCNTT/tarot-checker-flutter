/// The type of Tarot spread (trải bài).
enum SpreadType {
  pastPresentFuture,
  situationChallengeAdvice,
  mindBodySpirit,
}

/// Extension providing display labels for each spread type.
extension SpreadTypeExtension on SpreadType {
  String label(String locale) {
    switch (this) {
      case SpreadType.pastPresentFuture:
        return locale == 'vi'
            ? 'Quá Khứ - Hiện Tại - Tương Lai'
            : 'Past - Present - Future';
      case SpreadType.situationChallengeAdvice:
        return locale == 'vi'
            ? 'Tình Huống - Thách Thức - Lời Khuyên'
            : 'Situation - Challenge - Advice';
      case SpreadType.mindBodySpirit:
        return locale == 'vi'
            ? 'Tâm Trí - Thể Chất - Tinh Thần'
            : 'Mind - Body - Spirit';
    }
  }

  String description(String locale) {
    switch (this) {
      case SpreadType.pastPresentFuture:
        return locale == 'vi'
            ? 'Khám phá dòng chảy thời gian trong cuộc sống của bạn'
            : 'Explore the flow of time in your life';
      case SpreadType.situationChallengeAdvice:
        return locale == 'vi'
            ? 'Hiểu rõ tình huống hiện tại và nhận lời khuyên'
            : 'Understand your current situation and receive advice';
      case SpreadType.mindBodySpirit:
        return locale == 'vi'
            ? 'Cân bằng ba khía cạnh quan trọng của bản thân'
            : 'Balance the three important aspects of yourself';
    }
  }

  /// Labels for each position (card 1, 2, 3).
  List<String> positionLabels(String locale) {
    switch (this) {
      case SpreadType.pastPresentFuture:
        return locale == 'vi'
            ? ['Quá Khứ', 'Hiện Tại', 'Tương Lai']
            : ['Past', 'Present', 'Future'];
      case SpreadType.situationChallengeAdvice:
        return locale == 'vi'
            ? ['Tình Huống', 'Thách Thức', 'Lời Khuyên']
            : ['Situation', 'Challenge', 'Advice'];
      case SpreadType.mindBodySpirit:
        return locale == 'vi'
            ? ['Tâm Trí', 'Thể Chất', 'Tinh Thần']
            : ['Mind', 'Body', 'Spirit'];
    }
  }
}
