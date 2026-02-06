class Board {
  final String id;
  final String name;
  final String? description;
  final List<String> pinIds;
  final String coverImageUrl;
  final DateTime createdAt;

  Board({
    required this.id,
    required this.name,
    this.description,
    required this.pinIds,
    required this.coverImageUrl,
    required this.createdAt,
  });

  factory Board.fromJson(Map<String, dynamic> json) {
    return Board(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      pinIds: List<String>.from(json['pinIds'] ?? []),
      coverImageUrl: json['coverImageUrl'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'pinIds': pinIds,
      'coverImageUrl': coverImageUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Board copyWith({
    String? id,
    String? name,
    String? description,
    List<String>? pinIds,
    String? coverImageUrl,
    DateTime? createdAt,
  }) {
    return Board(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      pinIds: pinIds ?? this.pinIds,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
