import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_components.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../booking/data/models/booking_model.dart';
import '../providers/report_provider.dart';
import '../widgets/stat_card.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final report = context.watch<ReportProvider>();
    final isFreelancer = context.watch<AuthProvider>().isFreelancer;
    final summary = report.summary;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeader(
            title: isFreelancer ? 'Laporan Pendapatan' : 'Riwayat Transaksi',
            subtitle: isFreelancer
                ? 'Ringkasan pendapatan & status pesanan'
                : 'Daftar seluruh transaksi pemesanan jasa',
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh, color: AppColors.ink),
                onPressed: () => report.generateReport(),
              ),
            ],
          ),
          Expanded(
            child: summary == null
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: report.generateReport,
                    child: isFreelancer
                        ? _buildFreelancerReport(context, summary)
                        : _buildClientHistory(context, summary),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFreelancerReport(BuildContext context, dynamic summary) {
    final completedPaid = summary.clientTransactionHistory
        .where((b) => b.status == BookingStatus.selesai && b.isPaid)
        .toList();

    return ListView(
      padding: Responsive.pagePadding(context, hasFloatingNav: true, top: 4),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Pendapatan',
                style: AppTextStyles.caption.copyWith(color: AppColors.soft),
              ),
              const SizedBox(height: 8),
              Text(
                Formatters.currency(summary.totalRevenue),
                style: AppTextStyles.display.copyWith(color: AppColors.lime),
              ),
              const SizedBox(height: 6),
              Text(
                'Dari ${completedPaid.length} pesanan selesai & lunas',
                style: AppTextStyles.caption.copyWith(color: AppColors.soft),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: StatCard(
                title: 'Pesanan Selesai',
                value: '${summary.completedBookings}',
                color: AppColors.success,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                title: 'Dibatalkan / Tolak',
                value: '${summary.cancelledBookings}',
                color: AppColors.danger,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text('Transaksi Masuk', style: AppTextStyles.section),
        const SizedBox(height: 12),
        if (completedPaid.isEmpty)
          const AppEmptyState(
            icon: Icons.payments_outlined,
            title: 'Belum Ada Transaksi Lunas',
            description: 'Pendapatan dari pesanan lunas akan muncul di sini.',
          )
        else
          ...completedPaid.map<Widget>(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.serviceTitle, style: AppTextStyles.card),
                          const SizedBox(height: 4),
                          Text(
                            'Klien: ${item.clientName}',
                            style: AppTextStyles.caption,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '+${Formatters.currency(item.totalPrice)}',
                      style: AppTextStyles.card.copyWith(
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildClientHistory(BuildContext context, dynamic summary) {
    final history = summary.clientTransactionHistory as List<BookingModel>;

    if (history.isEmpty) {
      return const AppEmptyState(
        icon: Icons.history_outlined,
        title: 'Belum Ada Riwayat',
        description: 'Transaksi pemesanan jasa kamu akan tercatat di sini.',
      );
    }

    return ListView.builder(
      padding: Responsive.pagePadding(context, hasFloatingNav: true, top: 4),
      itemCount: history.length,
      itemBuilder: (context, index) {
        final item = history[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.serviceTitle,
                        style: AppTextStyles.card,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${Formatters.date(item.bookingDate)} • ${item.status.label}',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      Formatters.currency(item.totalPrice),
                      style: AppTextStyles.card,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.isPaid ? 'Lunas' : 'Belum Lunas',
                      style: AppTextStyles.caption.copyWith(
                        color: item.isPaid
                            ? AppColors.success
                            : AppColors.muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
