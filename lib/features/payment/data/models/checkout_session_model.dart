class CheckoutSessionModel {
  final String sessionId;
  final String merchantId;
  final String orderId;
  final bool isFree;

  const CheckoutSessionModel({
    required this.sessionId,
    required this.merchantId,
    required this.orderId,
    required this.isFree,
  });

  factory CheckoutSessionModel.fromJson(Map<String, dynamic> j) =>
      CheckoutSessionModel(
        sessionId:  j['sessionId']  as String? ?? '',
        merchantId: j['merchantId'] as String? ?? '',
        orderId:    j['orderId']    as String? ?? '',
        isFree:     j['free']       as bool?   ?? false,
      );
}
