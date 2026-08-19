enum PaymentMethod { creditCard, mada, applePay, bankTransfer }

sealed class PaymentState {}

final class PaymentInitial extends PaymentState {}

final class PaymentLoading extends PaymentState {}

final class PaymentMethodSelection extends PaymentState {
  final String orderId;
  final int amount;
  final String courseId;
  final String courseTitle;
  final PaymentMethod selectedMethod;

  PaymentMethodSelection({
    required this.orderId,
    required this.amount,
    required this.courseId,
    required this.courseTitle,
    required this.selectedMethod,
  });

  PaymentMethodSelection copyWith({PaymentMethod? selectedMethod}) =>
      PaymentMethodSelection(
        orderId: orderId,
        amount: amount,
        courseId: courseId,
        courseTitle: courseTitle,
        selectedMethod: selectedMethod ?? this.selectedMethod,
      );
}

final class PaymentCardEntry extends PaymentState {
  final String orderId;
  final int amount;
  final String courseId;
  final String courseTitle;
  final PaymentMethod method;

  PaymentCardEntry({
    required this.orderId,
    required this.amount,
    required this.courseId,
    required this.courseTitle,
    required this.method,
  });
}

final class PaymentProcessing extends PaymentState {}

final class PaymentSuccess extends PaymentState {
  final String orderId;
  final int amount;
  final String courseId;
  final String courseTitle;

  PaymentSuccess({
    required this.orderId,
    required this.amount,
    required this.courseId,
    required this.courseTitle,
  });
}

final class PaymentFailed extends PaymentState {
  final String orderId;
  final int amount;
  final String courseId;
  final String courseTitle;

  PaymentFailed({
    required this.orderId,
    required this.amount,
    required this.courseId,
    required this.courseTitle,
  });
}
