import 'package:detect_ovarian_cancer/features/subscription/view_models/subscription_cubit.dart';
import 'package:detect_ovarian_cancer/features/subscription/views/widgets/subscription_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SubscriptionCubit()..checkSubscription(),
      child: const Scaffold(
        backgroundColor: Colors.transparent,
        body: SubscriptionScreenBody(),
      ),
    );
  }
}

