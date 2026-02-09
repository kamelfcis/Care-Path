import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/constants/app_constants.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/models/ovacare_service_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeScreenBody(),
    );
  }
}

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBody(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: SizeConfig.height * 0.03,
            left: SizeConfig.width * 0.03,
            right: SizeConfig.width * 0.03,
            bottom: SizeConfig.height * 0.01,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                HedarSection(),
                SizedBox(height: SizeConfig.height * 0.03),
                InfoSection(),
                SizedBox(height: SizeConfig.height * 0.03),
                ServicesScetion(),
                SizedBox(height: SizeConfig.height * 0.03),
                CustomElevatedButtonWithIcon(
                  title: "Start New Analysis",
                  onPressed: () {
                    context
                        .pushReplacementScreen(RouteNames.scanScreen);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ServicesScetion extends StatelessWidget {
  const ServicesScetion({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var ovacareServices = AppConstants.ovacareServicesList;
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: SizeConfig.width * 0.03,
        mainAxisSpacing: SizeConfig.height * 0.015,
      ),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: ovacareServices.length,
      itemBuilder: (context, index) => GestureDetector(
        onTap: () {
          context.pushScreen(ovacareServices[index].routeName);
        },
        child: OvaCareServiceCard(
          ovacareService: ovacareServices[index],
        ),
      ),
    );
  }
}

class OvaCareServiceCard extends StatelessWidget {
  const OvaCareServiceCard({
    super.key,
    required this.ovacareService,
  });

  final OvaCareServiceModel ovacareService;

  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            ovacareService.image,
            height: SizeConfig.height * 0.08,
            fit: BoxFit.contain,
          ),
          SizedBox(height: SizeConfig.height * 0.015),
          Text(
            ovacareService.title,
            style: AppTextStyles.title20WhiteW500,
          ),
        ],
      ),
    );
  }
}

class InfoSection extends StatelessWidget {
  const InfoSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FrostedGlassContainer(
            child: OvaCareInfoCard(
              title: "Total Scans",
              value: "256",
            ),
          ),
        ),
        SizedBox(width: SizeConfig.width * 0.03),
        Expanded(
          child: FrostedGlassContainer(
            child: OvaCareInfoCard(
              title: "This week",
              value: "15",
            ),
          ),
        ),
      ],
    );
  }
}

class OvaCareInfoCard extends StatelessWidget {
  const OvaCareInfoCard({
    super.key,
    required this.title,
    required this.value,
  });
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.title16White70),
        SizedBox(height: SizeConfig.height * 0.005),
        Text(value, style: AppTextStyles.title24WhiteW500),
      ],
    );
  }
}

class HedarSection extends StatelessWidget {
  const HedarSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Row(
        children: [
          Image.asset(
            AppImages.homeImage,
            height: SizeConfig.height * 0.06,
            fit: BoxFit.contain,
          ),
          SizedBox(
            width: SizeConfig.width * 0.03,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "OvaCare AI",
                style: AppTextStyles.title20WhiteW500,
              ),
              Row(
                children: [
                  Icon(Icons.smart_button_rounded,
                      color: Colors.white70, size: SizeConfig.height * 0.02),
                  SizedBox(width: SizeConfig.width * 0.015),
                  Text("AI-Powered Detection",
                      style: AppTextStyles.title16White70),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
