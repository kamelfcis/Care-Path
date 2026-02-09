import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/helper/pick_image.dart';
import 'package:detect_ovarian_cancer/core/network/api/api_consumer.dart';
// import 'package:detect_ovarian_cancer/core/network/api/end_points.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/storage/upload_file.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
// import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
part 'scan_state.dart';

class ScanCubit extends Cubit<ScanState> {
  ScanCubit({required this.apiConsumer}) : super(ScanInitial()) {
    getPatients();
  }
  final ApiConsumer apiConsumer;
  // var
  File? scanImage;
  List<PatientModel> patientsList = [];
  AnalysisResultModel? analysisResultModel;
  var patientIdController = TextEditingController();
  // get patients by doctor id
  getPatients() async {
    try {
      emit(GetPatientsLoading());
      final response = await getDataWithSpacificId(
        tableName: "patients",
        id: getIt<SupabaseClient>().auth.currentUser!.id,
        primaryKey: "doctor_id",
      );
      patientsList = response.map(
        (e) {
          return PatientModel.fromJson(e);
        },
      ).toList();
      emit(GetPatientsSuccess());
    } on Exception catch (e) {
      emit(GetPatientsFailure(errorMessage: e.toString()));
    }
  }

  // pick image
  pickScannedImage({required ImageSource source}) async {
    if (patientIdController.text.isNotEmpty) {
      try {
        final image = await pickImage(source: source);
        if (image != null) {
          scanImage = File(image.path);
          emit(ScanImagePickedSuccess());
          return;
        }
      } catch (e) {
        emit(ScanImagePickedFailure(errorMessage: e.toString()));
      }
    } else {
      emit(SelectPatient());
    }
  }

  scanAnalysis() async {
    try {
      emit(ScanAnalysisLoading());
      // var response = await apiConsumer.post(
      //   EndPoints.predict,
      //   data: {
      //     'image': await dio.MultipartFile.fromFile(
      //       scanImage!.path,
      //       filename: scanImage!.path.split('/').last,
      //     ),
      //   },
      //   isformdata: true,
      // );
      // log(response.toString());
      await Future.delayed(const Duration(seconds: 2));
      analysisResultModel = AnalysisResultModel.fromJson({
        "predicted_label": "Oligodendroglioma",
        "predicted_description":
            "MRI scan reveals lesions suggestive of oligodendroglioma, a glial cell tumor. Additional medical evaluation and biopsy are recommended to confirm diagnosis and assess treatment options."
      });
      analysisResultModel!.scanImage = await uploadFileToSupabaseStorage(
          file: scanImage!, pucketName: "scans");
      analysisResultModel!.doctorId =
          getIt<SupabaseClient>().auth.currentUser!.id;
      analysisResultModel!.patientId = patientIdController.text;
      emit(ScanAnalysisSuccess());
    } catch (e) {
      log(e.toString());
      emit(ScanAnalysisFailure(errorMessage: e.toString()));
    }
  }
}
