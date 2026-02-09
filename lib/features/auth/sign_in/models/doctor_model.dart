class DoctorModel {
  final String id;
  final String name;
  final String hospital;
  final String email;

  DoctorModel({
    required this.id,
    required this.name,
    required this.hospital,
    required this.email,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
        id: json['id'],
        name: json['full_name'],
        hospital: json['hospital'],
        email: json['email'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': name,
        'hospital': hospital,
        'email': email,
      };
}
