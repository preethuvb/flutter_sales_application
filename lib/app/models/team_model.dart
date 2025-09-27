class TeamModel {
  final String id;
  final String name;
  final String? logoUrl;
  final String city;
  final String sport;
  final List<String> athleteIds;
  final int totalWins;
  final int totalLosses;
  final String description;
  final bool isActive;
  final DateTime createdAt;

  TeamModel({
    required this.id,
    required this.name,
    this.logoUrl,
    required this.city,
    required this.sport,
    this.athleteIds = const [],
    this.totalWins = 0,
    this.totalLosses = 0,
    this.description = '',
    this.isActive = true,
    required this.createdAt,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      id: json['id'],
      name: json['name'],
      logoUrl: json['logoUrl'],
      city: json['city'],
      sport: json['sport'],
      athleteIds: List<String>.from(json['athleteIds'] ?? []),
      totalWins: json['totalWins'] ?? 0,
      totalLosses: json['totalLosses'] ?? 0,
      description: json['description'] ?? '',
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logoUrl': logoUrl,
      'city': city,
      'sport': sport,
      'athleteIds': athleteIds,
      'totalWins': totalWins,
      'totalLosses': totalLosses,
      'description': description,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  double get winRate {
    if (totalWins + totalLosses == 0) return 0.0;
    return totalWins / (totalWins + totalLosses);
  }
}