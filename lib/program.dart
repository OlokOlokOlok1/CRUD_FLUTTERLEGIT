class Program {
  final String id;
  final String code;
  final String description;

  Program({
    required this.id,
    required this.code,
    required this.description,
  });

  factory Program.fromJson(Map<String, dynamic> json) => Program(
        id: json['id'] as String? ?? '',
        code: json['code'] as String? ?? '',
        description: json['description'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'code': code,
        'description': description,
      };
}
