class ChallengeModel {
  final String id;
  final String title;
  final String description;
  final String type; // 'team', 'athlete', 'event'
  final String targetId; // teamId or athleteId
  final String targetName;
  final double targetValue;
  final String targetMetric;
  final DateTime startTime;
  final DateTime endTime;
  final int totalBets;
  final int successfulBets;
  final bool isActive;
  final bool isCompleted;
  final DateTime createdAt;

  ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.targetId,
    required this.targetName,
    required this.targetValue,
    required this.targetMetric,
    required this.startTime,
    required this.endTime,
    this.totalBets = 0,
    this.successfulBets = 0,
    this.isActive = true,
    this.isCompleted = false,
    required this.createdAt,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) {
    return ChallengeModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      type: json['type'],
      targetId: json['targetId'],
      targetName: json['targetName'],
      targetValue: json['targetValue'].toDouble(),
      targetMetric: json['targetMetric'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      totalBets: json['totalBets'] ?? 0,
      successfulBets: json['successfulBets'] ?? 0,
      isActive: json['isActive'] ?? true,
      isCompleted: json['isCompleted'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'targetId': targetId,
      'targetName': targetName,
      'targetValue': targetValue,
      'targetMetric': targetMetric,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'totalBets': totalBets,
      'successfulBets': successfulBets,
      'isActive': isActive,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  double get successRate {
    if (totalBets == 0) return 0.0;
    return successfulBets / totalBets;
  }

  bool get isUpcoming {
    return startTime.isAfter(DateTime.now());
  }

  bool get isOngoing {
    final now = DateTime.now();
    return startTime.isBefore(now) && endTime.isAfter(now);
  }

  bool get isExpired {
    return endTime.isBefore(DateTime.now());
  }
}