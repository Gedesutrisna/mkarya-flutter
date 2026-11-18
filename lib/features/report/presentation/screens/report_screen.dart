import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/empty_state.dart';
import '../providers/report_provider.dart';
import '../widgets/stat_card.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reportProv = context.watch<ReportProvider>();
    final summary = reportProv.summary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan & Keuangan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Segarkan Laporan',
            onPressed: () => reportProv.generateReport(),
          ),
        ],
      ),
      body: reportProv.isLoading
          ? const Center(child: CircularProgressIndicator())
          : summary == null
              ? const EmptyState(
                  icon: Icons.bar_chart_outlined,
                  title: 'Data Belum Tersedia',
                  message: 'Tidak dapat menghitung laporan saat ini.',
                )
              : RefreshIndicator(
                  onRefresh: () => reportProv.generateReport(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Card Pendapatan Utama
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF1E3A8A).withValues(alpha: 0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.account_balance_wallet_outlined, color: Colors.white70, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    'Total Pendapatan Terkumpul',
                                    style: TextStyle(color: Colors.white70, fontSize: 13),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                Formatters.currency(summary.totalRevenue),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Dari total ${summary.completedBookings} transaksi jasa yang telah selesai.',
                                style: const TextStyle(color: Colors.white, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Grid Statistik
                        const Text(
                          'Ringkasan Kinerja Pesanan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: StatCard(
                                title: 'Pesanan Selesai',
                                value: '${summary.completedBookings}',
                                icon: Icons.check_circle_outline,
                                iconColor: const Color(0xFF10B981),
                                backgroundColor: const Color(0xFFF0FDF4),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: StatCard(
                                title: 'Sedang Berjalan',
                                value: '${summary.inProgressBookings}',
                                icon: Icons.pending_actions_outlined,
                                iconColor: const Color(0xFF3B82F6),
                                backgroundColor: const Color(0xFFEFF6FF),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: StatCard(
                                title: 'Menunggu Respon',
                                value: '${summary.pendingBookings}',
                                icon: Icons.hourglass_top_outlined,
                                iconColor: Colors.orange,
                                backgroundColor: const Color(0xFFFFFBEB),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: StatCard(
                                title: 'Tingkat Sukses',
                                value: '${summary.completionRate.toStringAsFixed(0)}%',
                                icon: Icons.trending_up,
                                iconColor: const Color(0xFF8B5CF6),
                                backgroundColor: const Color(0xFFF5F3FF),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Rincian Riwayat Transaksi Selesai
                        const Text(
                          'Riwayat Transaksi Selesai',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 10),

                        if (summary.completedList.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                'Belum ada transaksi dengan status selesai.',
                                style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                              ),
                            ),
                          )
                        else
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: summary.completedList.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final item = summary.completedList[index];
                              return Card(
                                margin: EdgeInsets.zero,
                                child: ListTile(
                                  leading: const CircleAvatar(
                                    backgroundColor: Color(0xFFDCFCE7),
                                    child: Icon(Icons.receipt_long, color: Color(0xFF10B981)),
                                  ),
                                  title: Text(
                                    item.productTitle,
                                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  subtitle: Text(
                                    'Klien: ${item.clientName} • ${Formatters.date(item.bookingDate)}',
                                    style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                                  ),
                                  trailing: Text(
                                    '+${Formatters.currency(item.price)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: Color(0xFF10B981),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
    );
  }
}

