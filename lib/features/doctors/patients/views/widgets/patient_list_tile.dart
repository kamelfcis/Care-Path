import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/patients/patients_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientListTile extends StatelessWidget {
  const PatientListTile({
    super.key,
    required this.patientModel,
  });
  final PatientModel patientModel;

  @override
  Widget build(BuildContext context) {
    final isOvarian = patientModel.type == 'ovarian';
    final typeColor =
        isOvarian ? Colors.blue.shade300 : Colors.pinkAccent.shade100;
    final typeIcon =
        isOvarian ? Icons.medical_services_rounded : Icons.favorite_rounded;
    final typeLabel = isOvarian ? "Ovarian" : "Breast";

    return Padding(
      padding: EdgeInsets.only(
        bottom: SizeConfig.height * 0.015,
      ),
      child: FrostedGlassContainer(
        hpadding: SizeConfig.width * 0.00,
        vpadding: SizeConfig.height * 0.005,
        child: ListTile(
          onTap: () async {
            final wasEdited = await Navigator.of(context).pushNamed(
              RouteNames.patientDetailsScreen,
              arguments: patientModel.toJson(),
            );
            if (wasEdited == true && context.mounted) {
              context.read<PatientsCubit>().getPatients();
            }
          },
          leading: CircleAvatar(
            radius: SizeConfig.width * 0.07,
            backgroundColor: AppColors.kPrimaryColor,
            child: Text(patientModel.name.substring(0, 1),
                style: AppTextStyles.title20WhiteW500),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(patientModel.name,
                    style: AppTextStyles.title18WhiteW500,
                    overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: typeColor.withOpacity(0.4),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      typeIcon,
                      color: typeColor,
                      size: 12,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      typeLabel,
                      style: TextStyle(
                        color: typeColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          subtitle: Text(patientModel.phoneNumber,
              style: AppTextStyles.title16White70),
        ),
      ),
    );
  }
}
