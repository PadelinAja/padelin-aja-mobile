class Review {
  final String? user;
  final String anonymousName;
  final int score;
  final String comment;
  final DateTime createdAt;

  Review({
    this.user,
    required this.anonymousName,
    required this.score,
    required this.comment,
    required this.createdAt,
  });
}