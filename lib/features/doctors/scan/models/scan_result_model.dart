import 'package:uuid/uuid.dart';

class AnalysisResultModel {
  final String id;
  final String predicatedLable;
  final String? predicatedDescription;
  String? scanImage;
  String? patientId;
  String? doctorId;
  DateTime? createdAt;
  AnalysisResultModel({
    required this.id,
    required this.predicatedLable,
    this.predicatedDescription,
    this.scanImage,
    this.patientId,
    this.doctorId,
    this.createdAt,
  });
  factory AnalysisResultModel.fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      id: json["id"] ?? Uuid().v4(),
      predicatedLable: json["predicted_label"],
      predicatedDescription: json["predicted_description"] ??
          "MRI scan shows abnormal growth in the brain region consistent with glioma. Further medical evaluation and biopsy are recommended to confirm the diagnosis and determine the tumor grade.",
      scanImage: json["scan_image"] ?? "",
      patientId: json["patient_id"] ?? "",
      doctorId: json["doctor_id"] ?? "",
      createdAt:json["created_at"] == null ? DateTime.now() : DateTime.parse(json["created_at"]),
    );
  }
  toJson() => {
        "id": id,
        "predicted_label": predicatedLable,
        "predicted_description": predicatedDescription,
        "scan_image": scanImage,
        "patient_id": patientId,
        "doctor_id": doctorId,
        "created_at": createdAt.toString()
      };
}
