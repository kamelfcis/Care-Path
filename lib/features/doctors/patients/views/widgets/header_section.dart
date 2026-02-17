import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/patients/patients_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final typeFilter = context.read<PatientsCubit>().typeFilter;
    final title = typeFilter != null
        ? '${typeFilter[0].toUpperCase()}${typeFilter.substring(1)} Patients'
        : 'Patients';

    return FrostedGlassContainer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomIconButton(
            hPadding: SizeConfig.width * 0.00,
            icon: Icons.arrow_back,
            onPressed: () => context.popScreen(),
          ),
          SizedBox(width: SizeConfig.width * 0.03),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.title20WhiteW500,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (typeFilter != null)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: typeFilter == 'breast'
                    ? Colors.pinkAccent.withOpacity(0.2)
                    : Colors.tealAccent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: typeFilter == 'breast'
                      ? Colors.pinkAccent.withOpacity(0.5)
                      : Colors.tealAccent.withOpacity(0.5),
                ),
              ),
              child: Text(
                typeFilter == 'breast' ? '🎀 Breast' : '🩺 Ovarian',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else
            Icon(
              Icons.group,
              color: Colors.white,
            ),
        ],
      ),
    );
  }
}
