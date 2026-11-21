enum FakePaymentMethod {
  bankTransfer,
  eWallet;

  String get label {
    switch (this) {
      case FakePaymentMethod.bankTransfer:
        return 'Transfer Bank (Simulasi)';
      case FakePaymentMethod.eWallet:
        return 'E-Wallet (Simulasi)';
    }
  }
}

class PaymentModel {
  final dynamic id; // Sesuai 'id' BIGSERIAL di tabel payments
  final dynamic bookingId; // Sesuai 'booking_id' BIGINT
  final FakePaymentMethod method; // Sesuai 'method' VARCHAR(30)
  final double amount; // Sesuai 'amount' DECIMAL(12,2)
  final String status; // Sesuai 'status' VARCHAR(20) ('Lunas')
  final DateTime paidAt; // Sesuai 'paid_at' TIMESTAMPTZ

  const PaymentModel({
    required this.id,
    required this.bookingId,
    required this.method,
    required this.amount,
    this.status = 'Lunas',
    required this.paidAt,
  });

  /// Konversi ke format Map snake_case untuk tabel 'payments' di Supabase
  Map<String, dynamic> toSupabaseMap() {
    return {
      'booking_id': bookingId,
      'method': method.label,
      'amount': amount,
      'status': status,
      'paid_at': paidAt.toIso8601String(),
    };
  }

  /// Parsing data dari respon tabel 'payments' di Supabase
  factory PaymentModel.fromSupabase(Map<String, dynamic> map) {
    return PaymentModel(
      id: map['id'],
      bookingId: map['booking_id'],
      method: (map['method'] as String?)?.contains('Wallet') == true
          ? FakePaymentMethod.eWallet
          : FakePaymentMethod.bankTransfer,
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      status: map['status'] ?? 'Lunas',
      paidAt: map['paid_at'] != null
          ? DateTime.parse(map['paid_at'])
          : DateTime.now(),
    );
  }
}
