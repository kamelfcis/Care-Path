import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/patients/patients_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchAndFilter extends StatelessWidget {
  const SearchAndFilter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomTextFormField(
            hintText: "search by name",
            prefixIcon: Icons.search,
            onChanged: (value) {
              context.read<PatientsCubit>().searchPatients(query: value);
            },
          ),
        ),
        SizedBox(width: SizeConfig.width * 0.02),
        CustomIconButton(
          backgroundColor: Colors.white10,
          iconColor: Colors.white,
          icon: Icons.filter_alt_outlined,
          onPressed: () {},
          vPadding: SizeConfig.height * 0.016,
          iconSize: SizeConfig.width * 0.08,
        )
      ],
    );
  }
}
