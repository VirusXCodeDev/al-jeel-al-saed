enum PaymentStatus { success, failed, pending }

class PaymentResultModel {
  final PaymentStatus status;

  const PaymentResultModel({required this.status});

  factory PaymentResultModel.fromJson(Map<String, dynamic> j) {
    final raw = ((j['payment'] as Map<String, dynamic>?)?['status']
            as String?)
        ?.toUpperCase();
    final status = switch (raw) {
      'SUCCESS' => PaymentStatus.success,
      'FAILED'  => PaymentStatus.failed,
      _         => PaymentStatus.pending,
    };
    return PaymentResultModel(status: status);
  }
}
