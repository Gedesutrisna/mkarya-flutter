import '../models/payment_model.dart';

abstract class IPaymentRepository {
  Future<List<PaymentModel>> getPayments();
  Future<void> submitPayment(PaymentModel payment);
}

class PaymentRepository implements IPaymentRepository {
  final List<PaymentModel> _payments = [];

  @override
  Future<List<PaymentModel>> getPayments() async {
    // TODO: Mahasiswa dapat menghubungkan ke penyimpanan lokal/database
    return List.unmodifiable(_payments);
  }

  @override
  Future<void> submitPayment(PaymentModel payment) async {
    // TODO: Mahasiswa dapat memodifikasi logika pencatatan transaksi
    _payments.insert(0, payment);
  }
}
