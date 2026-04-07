class PaymentConfig {
  final bool onlineEnabled;
  final List<String> enabledGateways;

  PaymentConfig({
    required this.onlineEnabled,
    required this.enabledGateways,
  });

  factory PaymentConfig.fromJson(Map<String, dynamic> json) {
    return PaymentConfig(
      onlineEnabled: json['online_enabled'] == 1 || json['online_enabled'] == true,
      enabledGateways: (json['enabled_gateways'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}
