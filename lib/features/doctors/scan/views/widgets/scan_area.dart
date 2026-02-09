import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/view_models/cubit/scan_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScanArea extends StatelessWidget {
  const ScanArea({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<ScanCubit>();
    return Expanded(
      child: FrostedGlassContainer(
        vpadding: 0,
        hpadding: 0,
        child: BlocBuilder<ScanCubit, ScanState>(
          buildWhen: (previous, current) => current is ScanImagePickedSuccess,
          builder: (context, state) {
            return cubit.scanImage != null
                ? Image.file(cubit.scanImage!, fit: BoxFit.cover)
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Scan Area",
                        style: AppTextStyles.title20WhiteW500,
                      ),
                      Text(
                        "DICOM, PNG, JPG images are supported",
                        style: AppTextStyles.title14White70,
                      ),
                    ],
                  );
          },
        ),
      ),
    );
  }
}
