import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/formatters.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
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
      appBar: AppBar(
        title: Text(isFreelancer ? 'Laporan' : 'Riwayat'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => report.generateReport(),
          ),
        ],
      ),
      body: summary == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: isFreelancer
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Pendapatan: ${Formatters.currency(summary.totalRevenue)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: StatCard(
                                title: 'Selesai',
                                value: '${summary.completedBookings}',
                                color: Colors.green,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: StatCard(
                                title: 'Dibatalkan',
                                value: '${summary.cancelledBookings}',
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : ListView(
                      children: summary.clientTransactionHistory.map((item) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            title: Text(item.serviceTitle),
                            subtitle: Text('Status: ${item.status.label}'),
                            trailing: Text(
                              Formatters.currency(item.totalPrice),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
    );
  }
}
