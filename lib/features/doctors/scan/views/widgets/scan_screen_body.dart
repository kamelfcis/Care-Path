import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:detect_ovarian_cancer/features/subscription/views/widgets/upgrade_dialog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_circular_progress_indecator.dart';
import 'package:detect_ovarian_cancer/core/components/custom_drop_down_button_form_field.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/view_models/cubit/scan_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/views/widgets/header_section.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/views/widgets/loading_overlay.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/views/widgets/pick_image_buttons.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/views/widgets/scan_area.dart';
import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ScanScreenBody extends StatelessWidget {
  const ScanScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<ScanCubit>();
    return GradientBody(
      child: BlocConsumer<ScanCubit, ScanState>(
        listener: (context, state) {
          if (state is SelectPatient) {
            CustomQuickAlert.warning(
              animationType: CustomQuickAlertAnimationType.slideInDown,
              title: "Warning",
              message: "Please select Patient first",
            );
          }
          if (state is ScanAnalysisSuccess) {
            context.pushReplacementScreen(
              RouteNames.analysisResultScreen,
              arguments: cubit.analysisResultModel!.toJson(),
            );
            CustomQuickAlert.success(
              animationType: CustomQuickAlertAnimationType.slideInDown,
              title: "Success",
              message: "Scan successfully",
            );
          }
          if (state is ScanAnalysisFailure) {
            CustomQuickAlert.error(
              animationType: CustomQuickAlertAnimationType.slideInDown,
              title: "Error",
              message: state.errorMessage,
            );
          }
          if (state is ScanLimitReached) {
            final subService = getIt<SubscriptionService>();
            final doctorId =
                getIt<SupabaseClient>().auth.currentUser?.id ?? '';
            subService.getActiveSubscription(doctorId).then((sub) {
              showUpgradeDialog(
                context: context,
                featureName: 'scan',
                dailyLimit: sub?.dailyScanLimit ?? 1,
                currentPlan: sub?.plan ?? 'free',
              );
            });
          }
        },
        buildWhen: (previous, current) =>
            current is ScanAnalysisLoading || previous is ScanAnalysisLoading,
        builder: (context, state) {
          return LoadingOverlay(
            isLoading: state is ScanAnalysisLoading,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.03,
                  vertical: SizeConfig.height * 0.01,
                ),
                child: Column(
                  children: [
                    HeaderSection(),
                    SizedBox(height: SizeConfig.height * 0.025),
                    ScanArea(),
                    SizedBox(height: SizeConfig.height * 0.02),
                    BlocBuilder<ScanCubit, ScanState>(
                      buildWhen: (previous, current) =>
                          current is GetPatientsLoading ||
                          current is GetPatientsSuccess ||
                          previous is GetPatientsLoading ||
                          previous is GetPatientsFailure,
                      builder: (context, state) {
                        return state is GetPatientsLoading
                            ? CustomCircularProgresIndecator()
                            : CustomDropDownButtonFormField(
                                items: cubit.patientsList,
                                itemLabelBuilder: (p0) => p0.name,
                                onChanged: (p0) =>
                                    cubit.patientIdController.text = p0!.id,
                                hintText: "Select Patient",
                                title: "Patient",
                                
                              );
                      },
                    ),
                    SizedBox(height: SizeConfig.height * 0.025),
                    PickImageButtons(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
