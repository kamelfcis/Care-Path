import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/helper/pick_image.dart';
import 'package:detect_ovarian_cancer/core/network/api/api_consumer.dart';
import 'package:detect_ovarian_cancer/core/network/gemini/gemini_service.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/add_data.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/storage/upload_file.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
part 'scan_state.dart';

class ScanCubit extends Cubit<ScanState> {
  ScanCubit({required this.apiConsumer}) : super(ScanInitial()) {
    getPatients();
  }
  final ApiConsumer apiConsumer;
  final GeminiService _geminiService = getIt<GeminiService>();
  final SubscriptionService _subscriptionService = getIt<SubscriptionService>();

  // var
  File? scanImage;
  List<PatientModel> patientsList = [];
  AnalysisResultModel? analysisResultModel;
  var patientIdController = TextEditingController();
  String scanType = 'ovarian'; // default scan type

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

      // 0. Check subscription scan limit
      final doctorId = getIt<SupabaseClient>().auth.currentUser!.id;
      final canScan = await _subscriptionService.canPerformScan(doctorId);
      if (!canScan) {
        emit(ScanLimitReached());
        return;
      }

      // 1. Upload scan image to Supabase Storage
      final imageUrl = await uploadFileToSupabaseStorage(
        file: scanImage!,
        pucketName: "scans",
      );

      if (imageUrl == null) {
        emit(ScanAnalysisFailure(errorMessage: 'Failed to upload scan image'));
        return;
      }

      // 2. Send image to Gemini for AI analysis
      final geminiResult = await _geminiService.analyzeScanImage(
        imageFile: scanImage!,
        scanType: scanType == 'ovarian' ? 'ovarian cancer ultrasound' : 'breast cancer mammogram/ultrasound',
      );

      final predictedLabel = geminiResult['predicted_label'] ?? 'Inconclusive';
      final predictedDescription = geminiResult['predicted_description'] ?? 'Analysis could not be completed.';

      // 3. Build analysis result model
      final patientId = patientIdController.text;

      analysisResultModel = AnalysisResultModel.fromJson({
        "predicted_label": predictedLabel,
        "predicted_description": predictedDescription,
        "scan_image": imageUrl,
        "patient_id": patientId,
        "doctor_id": doctorId,
      });

      // 4. Save scan result to patient_scans table
      await addData(
        tableName: 'patient_scans',
        data: {
          "patient_id": patientId,
          "doctor_id": doctorId,
          "scan_image": imageUrl,
          "predicted_label": predictedLabel,
          "predicted_description": predictedDescription,
        },
      );

      // 5. Record scan usage
      await _subscriptionService.recordUsage(
        doctorId: doctorId,
        usageType: 'scan',
      );

      log('✅ Scan analysis complete: $predictedLabel');
      emit(ScanAnalysisSuccess());
    } catch (e) {
      log(e.toString());
      emit(ScanAnalysisFailure(errorMessage: e.toString()));
    }
  }
}
