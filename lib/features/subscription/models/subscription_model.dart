class SubscriptionModel {
  final String id;
  final String doctorId;
  final String plan; // 'free', 'advanced', 'premium'
  final DateTime startDate;
  final DateTime? endDate;
  final bool isActive;
  final String? stripePaymentId;

  SubscriptionModel({
    required this.id,
    required this.doctorId,
    required this.plan,
    required this.startDate,
    this.endDate,
    this.isActive = true,
    this.stripePaymentId,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: json['id'] as String,
      doctorId: json['doctor_id'] as String,
      plan: json['plan'] as String? ?? 'free',
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : null,
      isActive: json['is_active'] as bool? ?? true,
      stripePaymentId: json['stripe_payment_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'doctor_id': doctorId,
        'plan': plan,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate?.toIso8601String(),
        'is_active': isActive,
        'stripe_payment_id': stripePaymentId,
      };

  // Plan limits
  int get dailyScanLimit {
    switch (plan) {
      case 'advanced':
        return 15;
      case 'premium':
        return -1; // unlimited
      default:
        return 1;
    }
  }

  int get dailyChatLimit {
    switch (plan) {
      case 'advanced':
      case 'premium':
        return -1; // unlimited
      default:
        return 5;
    }
  }

  int get priceUsd {
    switch (plan) {
      case 'advanced':
        return 15;
      case 'premium':
        return 55;
      default:
        return 0;
    }
  }

  bool get isFree => plan == 'free';
  bool get isAdvanced => plan == 'advanced';
  bool get isPremium => plan == 'premium';

  bool get hasUnlimitedScans => dailyScanLimit == -1;
  bool get hasUnlimitedChat => dailyChatLimit == -1;
}





