import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/payment_datasource.dart';
import '../../data/models/payment_result_model.dart';
import 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  final PaymentDatasource _ds;

  PaymentCubit(this._ds) : super(PaymentInitial());

  Future<void> startCheckout({
    required String courseId,
    required int amount,
    required String courseTitle,
  }) async {
    emit(PaymentLoading());
    try {
      final session = await _ds.createCheckout(courseId: courseId);
      if (session.isFree) {
        emit(PaymentSuccess(
          orderId: session.orderId,
          amount: amount,
          courseId: courseId,
          courseTitle: courseTitle,
        ));
      } else {
        emit(PaymentMethodSelection(
          orderId: session.orderId,
          amount: amount,
          courseId: courseId,
          courseTitle: courseTitle,
          selectedMethod: PaymentMethod.creditCard,
        ));
      }
    } catch (_) {
      emit(PaymentFailed(
        orderId: '',
        amount: amount,
        courseId: courseId,
        courseTitle: courseTitle,
      ));
    }
  }

  void selectMethod(PaymentMethod method) {
    final s = state;
    if (s is PaymentMethodSelection) emit(s.copyWith(selectedMethod: method));
  }

  void proceed() {
    final s = state;
    if (s is! PaymentMethodSelection) return;
    if (s.selectedMethod == PaymentMethod.creditCard ||
        s.selectedMethod == PaymentMethod.mada) {
      emit(PaymentCardEntry(
        orderId: s.orderId,
        amount: s.amount,
        courseId: s.courseId,
        courseTitle: s.courseTitle,
        method: s.selectedMethod,
      ));
    } else {
      _processPayment(s.orderId, s.amount, s.courseId, s.courseTitle);
    }
  }

  void backToMethodSelection() {
    final s = state;
    if (s is PaymentCardEntry) {
      emit(PaymentMethodSelection(
        orderId: s.orderId,
        amount: s.amount,
        courseId: s.courseId,
        courseTitle: s.courseTitle,
        selectedMethod: s.method,
      ));
    }
  }

  Future<void> submitCard({
    required String orderId,
    required int amount,
    required String courseId,
    required String courseTitle,
  }) =>
      _processPayment(orderId, amount, courseId, courseTitle);

  Future<void> retry() async {
    final s = state;
    if (s is PaymentFailed) {
      emit(PaymentMethodSelection(
        orderId: s.orderId,
        amount: s.amount,
        courseId: s.courseId,
        courseTitle: s.courseTitle,
        selectedMethod: PaymentMethod.creditCard,
      ));
    }
  }

  Future<void> _processPayment(
    String orderId,
    int amount,
    String courseId,
    String courseTitle,
  ) async {
    emit(PaymentProcessing());
    try {
      final result = await _ds.getPaymentResult(orderId: orderId);
      if (result.status == PaymentStatus.success) {
        emit(PaymentSuccess(
          orderId: orderId,
          amount: amount,
          courseId: courseId,
          courseTitle: courseTitle,
        ));
      } else {
        emit(PaymentFailed(
          orderId: orderId,
          amount: amount,
          courseId: courseId,
          courseTitle: courseTitle,
        ));
      }
    } catch (_) {
      emit(PaymentFailed(
        orderId: orderId,
        amount: amount,
        courseId: courseId,
        courseTitle: courseTitle,
      ));
    }
  }
}
