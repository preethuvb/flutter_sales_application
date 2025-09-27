class AthleteModel {
  final String id;
  final String name;
  final String? avatarUrl;
  final String position;
  final String teamId;
  final Map<String, dynamic> stats;
  final int totalGoals;
  final double performanceRating;
  final bool isActive;
  final DateTime createdAt;

  AthleteModel({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.position,
    required this.teamId,
    this.stats = const {},
    this.totalGoals = 0,
    this.performanceRating = 0.0,
    this.isActive = true,
    required this.createdAt,
  });

  factory AthleteModel.fromJson(Map<String, dynamic> json) {
    return AthleteModel(
      id: json['id'],
      name: json['name'],
      avatarUrl: json['avatarUrl'],
      position: json['position'],
      teamId: json['teamId'],
      stats: Map<String, dynamic>.from(json['stats'] ?? {}),
      totalGoals: json['totalGoals'] ?? 0,
      performanceRating: (json['performanceRating'] ?? 0.0).toDouble(),
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatarUrl': avatarUrl,
      'position': position,
      'teamId': teamId,
      'stats': stats,
      'totalGoals': totalGoals,
      'performanceRating': performanceRating,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}