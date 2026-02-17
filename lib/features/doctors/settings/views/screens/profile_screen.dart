import 'dart:ui';

import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/localization/app_translations.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/update_data.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/models/doctor_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:detect_ovarian_cancer/features/subscription/models/subscription_model.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _hospitalController;
  late final TextEditingController _emailController;
  bool _isLoading = false;
  bool _hasChanges = false;

  // Subscription data
  final SubscriptionService _subscriptionService = getIt<SubscriptionService>();
  SubscriptionModel? _subscription;
  int _remainingScans = 0;
  int _remainingChats = 0;
  bool _isLoadingSubscription = true;

  @override
  void initState() {
    super.initState();
    final doctor = getIt<CacheHelper>().getDoctorModel();
    _nameController = TextEditingController(text: doctor?.name ?? '');
    _hospitalController = TextEditingController(text: doctor?.hospital ?? '');
    _emailController = TextEditingController(text: doctor?.email ?? '');

    _nameController.addListener(_onChanged);
    _hospitalController.addListener(_onChanged);

    _loadSubscriptionData();
  }

  Future<void> _loadSubscriptionData() async {
    final doctorId = getIt<SupabaseClient>().auth.currentUser?.id;
    if (doctorId == null) return;

    try {
      final subscription =
          await _subscriptionService.getActiveSubscription(doctorId);
      final remainingScans =
          await _subscriptionService.getRemainingScanCount(doctorId);
      final remainingChats =
          await _subscriptionService.getRemainingChatCount(doctorId);

      if (mounted) {
        setState(() {
          _subscription = subscription;
          _remainingScans = remainingScans;
          _remainingChats = remainingChats;
          _isLoadingSubscription = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoadingSubscription = false);
      }
    }
  }

  void _onChanged() {
    final doctor = getIt<CacheHelper>().getDoctorModel();
    final changed = _nameController.text.trim() != (doctor?.name ?? '') ||
        _hospitalController.text.trim() != (doctor?.hospital ?? '');
    if (changed != _hasChanges) {
      setState(() => _hasChanges = changed);
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final userId = getIt<SupabaseClient>().auth.currentUser!.id;
      final newName = _nameController.text.trim();
      final newHospital = _hospitalController.text.trim();

      await updateData(
        tableName: 'doctors',
        id: userId,
        data: {
          'full_name': newName,
          'hospital': newHospital,
        },
      );

      // Update local cache
      final doctor = getIt<CacheHelper>().getDoctorModel();
      if (doctor != null) {
        getIt<CacheHelper>().saveDoctorModel(DoctorModel(
          id: doctor.id,
          name: newName,
          hospital: newHospital,
          email: doctor.email,
        ));
      }

      setState(() {
        _isLoading = false;
        _hasChanges = false;
      });

      CustomQuickAlert.success(
        animationType: CustomQuickAlertAnimationType.scale,
        title: "Success",
        message: "Profile updated successfully",
      );
    } catch (e) {
      setState(() => _isLoading = false);
      CustomQuickAlert.error(
        animationType: CustomQuickAlertAnimationType.scale,
        title: "Error",
        message: e.toString(),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _hospitalController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBody(
        child: SafeArea(
          child: Column(
            children: [
              // App bar
              _buildAppBar(screenWidth, isSmallScreen),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Avatar section
                        _buildAvatarSection(screenHeight, isSmallScreen)
                            .animate()
                            .fadeIn(duration: 600.ms)
                            .scale(
                              begin: const Offset(0.8, 0.8),
                              end: const Offset(1, 1),
                              duration: 700.ms,
                              curve: Curves.elasticOut,
                            ),

                        SizedBox(height: screenHeight * 0.03),

                        // Personal info section
                        _buildSection(
                          title: "Personal Information",
                          icon: Icons.person_outline_rounded,
                          delay: 200,
                          children: [
                            CustomTextFormFieldWithTitle(
                              title: "Full Name",
                              hintText: "Enter your full name",
                              prefixIcon: Icons.person_rounded,
                              controller: _nameController,
                            ),
                            SizedBox(height: screenHeight * 0.016),
                            CustomTextFormFieldWithTitle(
                              title: "Email Address",
                              hintText: "Email",
                              prefixIcon: Icons.email_rounded,
                              controller: _emailController,
                              enable: false,
                            ),
                            SizedBox(height: screenHeight * 0.016),
                            CustomTextFormFieldWithTitle(
                              title: "Hospital / Clinic",
                              hintText: "Enter hospital name",
                              prefixIcon: Icons.local_hospital_rounded,
                              controller: _hospitalController,
                            ),
                          ],
                        ),

                        SizedBox(height: screenHeight * 0.025),

                        // Account info section
                        _buildSection(
                          title: "Account Details",
                          icon: Icons.shield_outlined,
                          delay: 400,
                          children: [
                            _buildInfoRow(
                              Icons.badge_outlined,
                              "Doctor ID",
                              getIt<SupabaseClient>()
                                      .auth
                                      .currentUser
                                      ?.id
                                      .substring(0, 8) ??
                                  "N/A",
                              "...${getIt<SupabaseClient>().auth.currentUser?.id.substring(getIt<SupabaseClient>().auth.currentUser!.id.length - 4) ?? ''}",
                            ),
                            SizedBox(height: screenHeight * 0.012),
                            _buildInfoRow(
                              Icons.calendar_today_rounded,
                              "Member Since",
                              _formatDate(getIt<SupabaseClient>()
                                  .auth
                                  .currentUser
                                  ?.createdAt),
                              null,
                            ),
                          ],
                        ),

                        SizedBox(height: screenHeight * 0.025),

                        // Subscription section
                        _buildSubscriptionSection(
                            screenHeight, screenWidth, isSmallScreen),

                        SizedBox(height: screenHeight * 0.03),

                        // Save button
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: _hasChanges ? 1.0 : 0.5,
                          child: _isLoading
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : CustomElevatedButtonWithIcon(
                                  title: "Save Changes",
                                  icon: Icons.check_rounded,
                                  onPressed: _hasChanges ? _saveProfile : null,
                                ),
                        )
                            .animate()
                            .fadeIn(duration: 600.ms, delay: 600.ms)
                            .moveY(begin: 30, end: 0),

                        SizedBox(height: screenHeight * 0.03),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(double screenWidth, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: 8,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.popScreen(),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: isSmallScreen ? 18 : 20,
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.03),
          Text("Profile", style: AppTextStyles.title24WhiteBold),
          const Spacer(),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms)
        .moveY(begin: -20, end: 0);
  }

  Widget _buildAvatarSection(double screenHeight, bool isSmallScreen) {
    final doctor = getIt<CacheHelper>().getDoctorModel();
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(isSmallScreen ? 20 : 28),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.1),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Image.asset(
            AppImages.logoWithoutBackgroundImage,
            height: isSmallScreen ? screenHeight * 0.06 : screenHeight * 0.07,
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(height: screenHeight * 0.015),
        Text(
          doctor?.name ?? "Doctor",
          style: AppTextStyles.title24WhiteBold,
        ),
        SizedBox(height: 4),
        Text(
          doctor?.email ?? "",
          style: AppTextStyles.title14White70,
        ),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required int delay,
    required List<Widget> children,
  }) {
    final isSmallScreen = MediaQuery.of(context).size.height < 700;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: FrostedGlassContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                      ),
                    ),
                    child: Icon(
                      icon,
                      color: Colors.white.withOpacity(0.9),
                      size: isSmallScreen ? 16 : 18,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: isSmallScreen ? 14 : 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.015),
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.3),
                      Colors.white.withOpacity(0.05),
                    ],
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.015),
              ...children,
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: Duration(milliseconds: delay))
        .moveY(begin: 30, end: 0);
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
    String? suffix,
  ) {
    return Row(
      children: [
        Icon(icon, color: Colors.white54, size: 18),
        const SizedBox(width: 10),
        Text(
          label,
          style: AppTextStyles.title14White70,
        ),
        const Spacer(),
        Text(
          "$value${suffix ?? ''}",
          style: AppTextStyles.title14White.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildSubscriptionSection(
      double screenHeight, double screenWidth, bool isSmallScreen) {
    if (_isLoadingSubscription) {
      return _buildSection(
        title: "Subscription",
        icon: Icons.workspace_premium_rounded,
        delay: 500,
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: screenHeight * 0.02),
              child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white.withOpacity(0.7),
                  strokeWidth: 2.5,
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (_subscription == null) {
      return _buildSection(
        title: "Subscription",
        icon: Icons.workspace_premium_rounded,
        delay: 500,
        children: [
          Text(
            "No active subscription",
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: isSmallScreen ? 13 : 14,
            ),
          ),
          SizedBox(height: screenHeight * 0.015),
          _buildChangePlanButton(isSmallScreen),
        ],
      );
    }

    final sub = _subscription!;
    final String planName;
    switch (sub.plan) {
      case 'free':
        planName = context.tr('free_plan');
        break;
      case 'advanced':
        planName = context.tr('advanced_plan');
        break;
      case 'premium':
        planName = context.tr('premium_plan');
        break;
      default:
        planName = '${sub.plan[0].toUpperCase()}${sub.plan.substring(1)}';
    }

    // Plan colors
    Color planColor;
    IconData planIcon;
    switch (sub.plan) {
      case 'premium':
        planColor = AppColors.kFourthButtonColor;
        planIcon = Icons.diamond_rounded;
        break;
      case 'advanced':
        planColor = AppColors.kPrimaryButtonColor;
        planIcon = Icons.rocket_launch_rounded;
        break;
      default:
        planColor = Colors.tealAccent;
        planIcon = Icons.card_giftcard_rounded;
    }

    return _buildSection(
      title: context.tr('subscription'),
      icon: Icons.workspace_premium_rounded,
      delay: 500,
      children: [
        // Current plan badge
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.04,
            vertical: isSmallScreen ? 12 : 16,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                planColor.withOpacity(0.25),
                planColor.withOpacity(0.08),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: planColor.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
                decoration: BoxDecoration(
                  color: planColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: planColor.withOpacity(0.3)),
                ),
                child: Icon(
                  planIcon,
                  color: planColor,
                  size: isSmallScreen ? 20 : 24,
                ),
              ),
              SizedBox(width: screenWidth * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          planName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isSmallScreen ? 16 : 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: Colors.green.withOpacity(0.5)),
                          ),
                          child: Text(
                            context.tr('active'),
                            style: TextStyle(
                              color: Colors.greenAccent,
                              fontSize: isSmallScreen ? 10 : 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sub.isFree
                          ? context.tr('free_forever')
                          : '\$${sub.priceUsd}${context.tr('per_month')}',
                      style: TextStyle(
                        color: planColor,
                        fontSize: isSmallScreen ? 14 : 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: screenHeight * 0.018),

        // Usage stats
        Row(
          children: [
            Expanded(
              child: _buildUsageStat(
                icon: Icons.document_scanner_rounded,
                label: context.tr('scans_today'),
                value: sub.hasUnlimitedScans
                    ? context.tr('unlimited')
                    : '$_remainingScans / ${sub.dailyScanLimit}',
                color: AppColors.kPrimaryButtonColor,
                progress: sub.hasUnlimitedScans
                    ? 1.0
                    : _remainingScans / sub.dailyScanLimit,
                isSmallScreen: isSmallScreen,
              ),
            ),
            SizedBox(width: screenWidth * 0.03),
            Expanded(
              child: _buildUsageStat(
                icon: Icons.chat_bubble_outline_rounded,
                label: context.tr('chats_today'),
                value: sub.hasUnlimitedChat
                    ? context.tr('unlimited')
                    : '$_remainingChats / ${sub.dailyChatLimit}',
                color: AppColors.kFourthButtonColor,
                progress: sub.hasUnlimitedChat
                    ? 1.0
                    : _remainingChats / sub.dailyChatLimit,
                isSmallScreen: isSmallScreen,
              ),
            ),
          ],
        ),

        SizedBox(height: screenHeight * 0.012),

        // Dates row
        if (sub.endDate != null) ...[
          Row(
            children: [
              Icon(Icons.calendar_today_rounded,
                  color: Colors.white54, size: 16),
              const SizedBox(width: 8),
              Text(
                '${context.tr('renews')}: ${_formatDate(sub.endDate?.toIso8601String())}',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: isSmallScreen ? 12 : 13,
                ),
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.012),
        ],

        // Change plan button
        _buildChangePlanButton(isSmallScreen),
      ],
    );
  }

  Widget _buildUsageStat({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required double progress,
    required bool isSmallScreen,
  }) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: isSmallScreen ? 16 : 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: isSmallScreen ? 11 : 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: isSmallScreen ? 6 : 8),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallScreen ? 13 : 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: isSmallScreen ? 6 : 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              backgroundColor: Colors.white.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChangePlanButton(bool isSmallScreen) {
    return SizedBox(
      width: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.kFourthButtonColor,
              AppColors.kFourthButtonColor.withOpacity(0.7),
            ],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.kFourthButtonColor.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ElevatedButton.icon(
          onPressed: () {
            context.pushScreen(RouteNames.subscriptionScreen);
          },
          icon: Icon(
            Icons.swap_horiz_rounded,
            color: Colors.white,
            size: isSmallScreen ? 18 : 20,
          ),
          label: Text(
            _subscription == null ? context.tr('choose_a_plan') : context.tr('change_plan'),
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallScreen ? 14 : 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 12 : 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return "N/A";
    try {
      final date = DateTime.parse(dateStr);
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return "${months[date.month - 1]} ${date.day}, ${date.year}";
    } catch (_) {
      return "N/A";
    }
  }
}

