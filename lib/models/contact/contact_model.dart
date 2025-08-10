class ContactModel {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String message;
  final DateTime createdAt;

  ContactModel({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.message,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'message': message,
        'created_at': createdAt.toIso8601String(),
      };

  factory ContactModel.fromMap(Map<String, dynamic> map) => ContactModel(
        id: map['id'] as int?,
        name: map['name'] as String,
        email: map['email'] as String,
        phone: map['phone'] as String,
        message: map['message'] as String,
        createdAt: DateTime.parse(map['created_at'] as String),
      );
}
