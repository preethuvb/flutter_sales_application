class LiveStreamModel {
  final String id;
  final String title;
  final String description;
  final String streamUrl;
  final String thumbnailUrl;
  final String teamId;
  final String? athleteId;
  final bool isLive;
  final int viewerCount;
  final DateTime startedAt;
  final DateTime? endedAt;
  final List<String> tags;

  LiveStreamModel({
    required this.id,
    required this.title,
    required this.description,
    required this.streamUrl,
    required this.thumbnailUrl,
    required this.teamId,
    this.athleteId,
    this.isLive = false,
    this.viewerCount = 0,
    required this.startedAt,
    this.endedAt,
    this.tags = const [],
  });

  factory LiveStreamModel.fromJson(Map<String, dynamic> json) {
    return LiveStreamModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      streamUrl: json['streamUrl'],
      thumbnailUrl: json['thumbnailUrl'],
      teamId: json['teamId'],
      athleteId: json['athleteId'],
      isLive: json['isLive'] ?? false,
      viewerCount: json['viewerCount'] ?? 0,
      startedAt: DateTime.parse(json['startedAt']),
      endedAt: json['endedAt'] != null ? DateTime.parse(json['endedAt']) : null,
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'streamUrl': streamUrl,
      'thumbnailUrl': thumbnailUrl,
      'teamId': teamId,
      'athleteId': athleteId,
      'isLive': isLive,
      'viewerCount': viewerCount,
      'startedAt': startedAt.toIso8601String(),
      'endedAt': endedAt?.toIso8601String(),
      'tags': tags,
    };
  }
}