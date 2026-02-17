class PatientModel {
  final String id;
  final String name;
  final String email;
  final DateTime dateOfBirth;
  final String phoneNumber;
  final String? notes;
  final String type; // 'ovarian' or 'breast'

  PatientModel({
    required this.id,
    required this.name,
    required this.email,
    required this.dateOfBirth,
    required this.phoneNumber,
    this.notes,
    this.type = 'ovarian',
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'] as String,
      name: json['full_name'] as String,
      email: json['email'] as String,
      dateOfBirth: DateTime.parse(json['date_of_birth'] as String),
      phoneNumber: json['phone_number'] as String,
      notes: json['notes'] as String?,
      type: json['type'] as String? ?? 'ovarian',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': name,
      'email': email,
      'date_of_birth': dateOfBirth.toIso8601String(),
      'phone_number': phoneNumber,
      'notes': notes,
      'type': type,
    };
  }
}
