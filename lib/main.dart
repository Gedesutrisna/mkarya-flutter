import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/booking/data/repositories/booking_repository.dart';
import 'features/booking/presentation/providers/booking_provider.dart';
import 'features/booking/presentation/screens/booking_list_screen.dart';
import 'features/product/data/repositories/product_repository.dart';
import 'features/product/presentation/providers/product_provider.dart';
import 'features/product/presentation/screens/product_form_screen.dart';
import 'features/product/presentation/screens/product_list_screen.dart';
import 'features/report/presentation/providers/report_provider.dart';
import 'features/report/presentation/screens/report_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MKaryaApp());
}

class MKaryaApp extends StatelessWidget {
  final IProductRepository? productRepository;
  final IBookingRepository? bookingRepository;

  const MKaryaApp({
    super.key,
    this.productRepository,
    this.bookingRepository,
  });

  @override
  Widget build(BuildContext context) {
    final prodRepo = productRepository ?? ProductRepository();
    final bookRepo = bookingRepository ?? BookingRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductProvider(repository: prodRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => BookingProvider(repository: bookRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => ReportProvider(bookingRepository: bookRepo),
        ),
      ],
      child: MaterialApp(
        title: 'mKarya - Platform Freelancer',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainNavigationScreen(),
      ),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    ProductListScreen(),
    BookingListScreen(),
    ReportScreen(),
    ProductFormScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          // Ketika berpindah ke tab Laporan, refresh datanya secara otomatis
          if (index == 2) {
            context.read<ReportProvider>().generateReport();
          }
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Katalog',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Booking',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics),
            label: 'Laporan',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_box_outlined),
            selectedIcon: Icon(Icons.add_box),
            label: 'Input Jasa',
          ),
        ],
      ),
    );
  }
}
