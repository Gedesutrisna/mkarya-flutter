import 'package:flutter/foundation.dart';
import '../../data/models/payment_model.dart';
import '../../data/repositories/payment_repository.dart';

class PaymentProvider extends ChangeNotifier {
  final IPaymentRepository _repository;

  PaymentProvider({required IPaymentRepository repository})
    : _repository = repository;

  bool _isProcessing = false;
  String? _errorMessage;

  bool get isProcessing => _isProcessing;
  String? get errorMessage => _errorMessage;

  /// Simulasi Fake Payment sesuai aturan (bukan gateway asli)
  Future<bool> processFakePayment({
    required String bookingId,
    required double amount,
    required FakePaymentMethod method,
  }) async {
    _isProcessing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulasi delay pembayaran
      await Future.delayed(const Duration(milliseconds: 300));

      final payment = PaymentModel(
        id: 'pay-${DateTime.now().millisecondsSinceEpoch}',
        bookingId: bookingId,
        method: method,
        amount: amount,
        paidAt: DateTime.now(),
      );

      await _repository.submitPayment(payment);
      return true;
    } catch (e) {
      _errorMessage = 'Gagal memproses pembayaran: $e';
      return false;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }
}
