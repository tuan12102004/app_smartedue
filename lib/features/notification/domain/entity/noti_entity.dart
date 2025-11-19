class NotiEntity {
  final int? id;
  final String? title;
  final String? message;
  final int? status;
  final String? createdAt;

  NotiEntity({
    required this.id,
    required this.title,
    required this.message,
    required this.status,
    required this.createdAt,
  });

  NotiEntity copyWith({
    int? id,
    String? title,
    String? message,
    String? image,
    int? status,
    String? createdAt,
  }) {
    return NotiEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
