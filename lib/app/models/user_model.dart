class UserModel {
  final String id;
  final String email;
  final String name;
  final String? avatarUrl;
  final int credits;
  final List<String> followedTeams;
  final List<String> followedAthletes;
  final List<String> achievements;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.avatarUrl,
    this.credits = 1000,
    this.followedTeams = const [],
    this.followedAthletes = const [],
    this.achievements = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      avatarUrl: json['avatarUrl'],
      credits: json['credits'] ?? 1000,
      followedTeams: List<String>.from(json['followedTeams'] ?? []),
      followedAthletes: List<String>.from(json['followedAthletes'] ?? []),
      achievements: List<String>.from(json['achievements'] ?? []),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'avatarUrl': avatarUrl,
      'credits': credits,
      'followedTeams': followedTeams,
      'followedAthletes': followedAthletes,
      'achievements': achievements,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? avatarUrl,
    int? credits,
    List<String>? followedTeams,
    List<String>? followedAthletes,
    List<String>? achievements,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      credits: credits ?? this.credits,
      followedTeams: followedTeams ?? this.followedTeams,
      followedAthletes: followedAthletes ?? this.followedAthletes,
      achievements: achievements ?? this.achievements,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}