import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/lotties/app_lotties.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/models/ovacare_service_model.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/models/on_boarding_model.dart';

class AppConstants {
  // on boarding list
  static List<OnBoardingStepModel> onBoardingList = <OnBoardingStepModel>[
    OnBoardingStepModel(
      image: AppLotties.aiLottie,
      title: "AI-Powered Detection",
      subTitle:
          "Advanced machine learning algorithms for accurate ovarian cancer classification",
    ),
    OnBoardingStepModel(
      image: AppLotties.fastLottie,
      title: "Fast & Accurate",
      subTitle:
          "Get results in seconds with industry-leading 95%+ accuracy rates",
    ),
    OnBoardingStepModel(
      image: AppLotties.secureLottie,
      title: "Secure & Private",
      subTitle:
          "Your patient data is encrypted and stored with medical-grade security",
    ),
  ];
  // ovacare services list
  static List<OvaCareServiceModel> ovacareServicesList = <OvaCareServiceModel>[
    OvaCareServiceModel(
      title: "New Scan",
      image: AppImages.newScanImage,
      routeName: RouteNames.analysisHistoryScreen,
    ),
    OvaCareServiceModel(
      title: "Results",
      image: AppImages.resultsImage,
      routeName: RouteNames.analysisResultScreen,
    ),
    OvaCareServiceModel(
      title: "History",
      image: AppImages.historyImage,
      routeName: RouteNames.analysisHistoryScreen,
    ),
    OvaCareServiceModel(
      title: "Patients Info",
      image: AppImages.patientInfoImage,
      routeName: RouteNames.patientsScreen,
    ),
  ];
  // filter history result list
  static List<String> filterHistoryResultList = <String>[
    "All",
    "This Week",
    "This Month",
    "High Risk",
  ];
}
