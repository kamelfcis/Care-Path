import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/view_models/cubit/scan_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class PickImageButtons extends StatelessWidget {
  const PickImageButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<ScanCubit>();
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: CustomElevatedButtonWithIcon(
                title: "Gallary",
                icon: Icons.image,
                onPressed: () {
                  cubit.pickScannedImage(source: ImageSource.gallery);
                },
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.03),
            Expanded(
              child: CustomElevatedButtonWithIcon(
                title: "Camera",
                icon: Icons.camera_alt,
                onPressed: () {
                  cubit.pickScannedImage(source: ImageSource.camera);
                },
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.015),
        BlocBuilder<ScanCubit, ScanState>(
          buildWhen: (previous, current) =>
              current is ScanImagePickedSuccess ||
              previous is ScanImagePickedSuccess,
          builder: (context, state) {
            if (state is ScanImagePickedSuccess) {
              return CustomElevatedButtonWithIcon(
                title: "Analyze Scan",
                onPressed: () async {
                  await cubit.scanAnalysis();
                },
              );
            }
            return SizedBox();
          },
        ),
      ],
    );
  }
}
