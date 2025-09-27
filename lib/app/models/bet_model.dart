class BetModel {
  final String id;
  final String userId;
  final String challengeId;
  final String challengeTitle;
  final int stake;
  final String prediction; // 'over', 'under', 'win', 'lose'
  final bool isSuccessful;
  final bool isResolved;
  final int creditsEarned;
  final DateTime placedAt;
  final DateTime? resolvedAt;

  BetModel({
    required this.id,
    required this.userId,
    required this.challengeId,
    required this.challengeTitle,
    required this.stake,
    required this.prediction,
    this.isSuccessful = false,
    this.isResolved = false,
    this.creditsEarned = 0,
    required this.placedAt,
    this.resolvedAt,
  });

  factory BetModel.fromJson(Map<String, dynamic> json) {
    return BetModel(
      id: json['id'],
      userId: json['userId'],
      challengeId: json['challengeId'],
      challengeTitle: json['challengeTitle'],
      stake: json['stake'],
      prediction: json['prediction'],
      isSuccessful: json['isSuccessful'] ?? false,
      isResolved: json['isResolved'] ?? false,
      creditsEarned: json['creditsEarned'] ?? 0,
      placedAt: DateTime.parse(json['placedAt']),
      resolvedAt: json['resolvedAt'] != null ? DateTime.parse(json['resolvedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'challengeId': challengeId,
      'challengeTitle': challengeTitle,
      'stake': stake,
      'prediction': prediction,
      'isSuccessful': isSuccessful,
      'isResolved': isResolved,
      'creditsEarned': creditsEarned,
      'placedAt': placedAt.toIso8601String(),
      'resolvedAt': resolvedAt?.toIso8601String(),
    };
  }

  BetModel copyWith({
    String? id,
    String? userId,
    String? challengeId,
    String? challengeTitle,
    int? stake,
    String? prediction,
    bool? isSuccessful,
    bool? isResolved,
    int? creditsEarned,
    DateTime? placedAt,
    DateTime? resolvedAt,
  }) {
    return BetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      challengeId: challengeId ?? this.challengeId,
      challengeTitle: challengeTitle ?? this.challengeTitle,
      stake: stake ?? this.stake,
      prediction: prediction ?? this.prediction,
      isSuccessful: isSuccessful ?? this.isSuccessful,
      isResolved: isResolved ?? this.isResolved,
      creditsEarned: creditsEarned ?? this.creditsEarned,
      placedAt: placedAt ?? this.placedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }
}