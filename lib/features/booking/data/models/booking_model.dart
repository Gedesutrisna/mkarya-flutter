enum BookingStatus {
  pending,
  diterima,
  ditolak,
  dikerjakan,
  selesai,
  dibatalkan;

  String get label {
    switch (this) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.diterima:
        return 'Diterima';
      case BookingStatus.ditolak:
        return 'Ditolak';
      case BookingStatus.dikerjakan:
        return 'Dikerjakan';
      case BookingStatus.selesai:
        return 'Selesai';
      case BookingStatus.dibatalkan:
        return 'Dibatalkan';
    }
  }

  static BookingStatus fromString(String val) {
    return BookingStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == val.toLowerCase(),
      orElse: () => BookingStatus.pending,
    );
  }
}

class BookingModel {
  final dynamic id;
  final dynamic clientId;
  final String clientName;
  final String clientContact;
  final dynamic freelancerId;
  final String freelancerName;
  final dynamic serviceId;
  final String serviceTitle;
  final double totalPrice;
  final DateTime bookingDate;
  final String notes;
  final BookingStatus status;
  final String? rejectNote;
  final bool isPaid;
  final bool hasReviewed;

  const BookingModel({
    required this.id,
    this.clientId = 1,
    required this.clientName,
    this.clientContact = '',
    this.freelancerId = 1,
    required this.freelancerName,
    required this.serviceId,
    required this.serviceTitle,
    required this.totalPrice,
    required this.bookingDate,
    required this.notes,
    this.status = BookingStatus.pending,
    this.rejectNote,
    this.isPaid = false,
    this.hasReviewed = false,
  });

  BookingModel copyWith({
    dynamic id,
    dynamic clientId,
    String? clientName,
    String? clientContact,
    dynamic freelancerId,
    String? freelancerName,
    dynamic serviceId,
    String? serviceTitle,
    double? totalPrice,
    DateTime? bookingDate,
    String? notes,
    BookingStatus? status,
    String? rejectNote,
    bool? isPaid,
    bool? hasReviewed,
  }) {
    return BookingModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      clientContact: clientContact ?? this.clientContact,
      freelancerId: freelancerId ?? this.freelancerId,
      freelancerName: freelancerName ?? this.freelancerName,
      serviceId: serviceId ?? this.serviceId,
      serviceTitle: serviceTitle ?? this.serviceTitle,
      totalPrice: totalPrice ?? this.totalPrice,
      bookingDate: bookingDate ?? this.bookingDate,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      rejectNote: rejectNote ?? this.rejectNote,
      isPaid: isPaid ?? this.isPaid,
      hasReviewed: hasReviewed ?? this.hasReviewed,
    );
  }
}
