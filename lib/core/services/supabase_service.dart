import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';

class SupabaseService {
  SupabaseService._();

  static SupabaseClient get client => SupabaseConfig.client;

  static const tableServices = 'services';
  static const tableBookings = 'bookings';
  static const tablePayments = 'payments';
  static const tableReviews = 'reviews';

  static Future<List<Map<String, dynamic>>> getServices() async {
    final res = await client.from(tableServices).select();
    return List<Map<String, dynamic>>.from(res);
  }

  static Future<void> createService(Map<String, dynamic> data) async {
    await client.from(tableServices).insert(data);
  }

  static Future<List<Map<String, dynamic>>> getBookings() async {
    final res = await client.from(tableBookings).select();
    return List<Map<String, dynamic>>.from(res);
  }

  static Future<void> createBooking(Map<String, dynamic> data) async {
    await client.from(tableBookings).insert(data);
  }

  static Future<void> updateBookingStatus(dynamic id, String status) async {
    await client.from(tableBookings).update({'status': status}).eq('id', id);
  }

  static Future<void> createPayment(Map<String, dynamic> data) async {
    await client.from(tablePayments).insert(data);
  }

  static Future<void> createReview(Map<String, dynamic> data) async {
    await client.from(tableReviews).insert(data);
  }
}
