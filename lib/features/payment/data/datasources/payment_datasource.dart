// ignore_for_file: unused_field, unused_import
import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/checkout_session_model.dart';
import '../models/payment_result_model.dart';

class PaymentDatasource {
  final ApiService _api;
  PaymentDatasource(this._api);

  // TODO: Remove mock delay and uncomment real API call when MepsPay is ready.
  Future<CheckoutSessionModel> createCheckout({
    String? courseId,
    String? invoiceId,
  }) async {
    assert(courseId != null || invoiceId != null, 'Must supply courseId or invoiceId');

    // ── MOCK ──────────────────────────────────────────────────────────────
    await Future.delayed(const Duration(milliseconds: 900));
    final ts = DateTime.now().millisecondsSinceEpoch.toString();
    return CheckoutSessionModel(
      sessionId:  'mock-session-$ts',
      merchantId: 'mock-merchant',
      orderId:    'TXN-${ts.substring(ts.length - 7)}',
      isFree:     false,
    );
    // ── REAL (uncomment when gateway ready) ───────────────────────────────
    // final body = courseId != null
    //     ? {'courseId': courseId}
    //     : {'invoiceId': invoiceId};
    // final res = await _api.post(PaymentEndpoints.checkout, body)
    //     as Map<String, dynamic>;
    // return CheckoutSessionModel.fromJson(res['data'] as Map<String, dynamic>);
  }

  // TODO: Remove mock and uncomment real call when MepsPay is ready.
  Future<PaymentResultModel> getPaymentResult({
    required String orderId,
    String? resultIndicator,
  }) async {
    // ── MOCK ──────────────────────────────────────────────────────────────
    await Future.delayed(const Duration(seconds: 2));
    return const PaymentResultModel(status: PaymentStatus.success);
    // ── REAL (uncomment when gateway ready) ───────────────────────────────
    // final res = await _api.get(
    //   PaymentEndpoints.result,
    //   queryParameters: {
    //     'orderId': orderId,
    //     'resultIndicator': ?resultIndicator,
    //   },
    // ) as Map<String, dynamic>;
    // return PaymentResultModel.fromJson(res);
  }
}
