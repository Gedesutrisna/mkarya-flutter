import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'core/config/supabase_config.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/booking/data/repositories/booking_repository.dart';
import 'features/booking/presentation/providers/booking_provider.dart';
import 'features/booking/presentation/screens/booking_list_screen.dart';
import 'features/payment/data/repositories/payment_repository.dart';
import 'features/payment/presentation/providers/payment_provider.dart';
import 'features/product/data/repositories/product_repository.dart';
import 'features/product/presentation/providers/product_provider.dart';
import 'features/product/presentation/screens/product_form_screen.dart';
import 'features/product/presentation/screens/product_list_screen.dart';
import 'features/report/presentation/providers/report_provider.dart';
import 'features/report/presentation/screens/report_screen.dart';
import 'features/review/data/repositories/review_repository.dart';
import 'features/review/presentation/providers/review_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: ".env");
  } catch (_) {}
  await SupabaseConfig.initialize();
  runApp(const MKaryaApp());
}

class MKaryaApp extends StatelessWidget {
  final IProductRepository? productRepository;
  final IBookingRepository? bookingRepository;

  const MKaryaApp({super.key, this.productRepository, this.bookingRepository});

  @override
  Widget build(BuildContext context) {
    final prodRepo = productRepository ?? ProductRepository();
    final bookRepo = bookingRepository ?? BookingRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(repository: prodRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => BookingProvider(repository: bookRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => PaymentProvider(repository: PaymentRepository()),
        ),
        ChangeNotifierProvider(
          create: (_) => ReviewProvider(repository: ReviewRepository()),
        ),
        ChangeNotifierProvider(
          create: (_) => ReportProvider(bookingRepository: bookRepo),
        ),
      ],
      child: MaterialApp(
        title: 'mKarya',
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

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isFreelancer = auth.isFreelancer;

    final clientScreens = const [
      ProductListScreen(),
      BookingListScreen(),
      ReportScreen(),
    ];

    final freelancerScreens = const [
      BookingListScreen(),
      ProductFormScreen(),
      ReportScreen(),
    ];

    final screens = isFreelancer ? freelancerScreens : clientScreens;

    return Scaffold(
      appBar: AppBar(
        title: Text(isFreelancer ? 'mKarya (Freelancer)' : 'mKarya (Client)'),
        actions: [
          TextButton(
            onPressed: () {
              auth.toggleRole();
              setState(() => _currentIndex = 0);
            },
            child: Text(isFreelancer ? 'Ke Client' : 'Ke Freelancer'),
          ),
        ],
      ),
      body: screens[_currentIndex.clamp(0, screens.length - 1)],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex.clamp(0, screens.length - 1),
        onDestinationSelected: (i) {
          if (i == 2) context.read<ReportProvider>().generateReport();
          setState(() => _currentIndex = i);
        },
        destinations: isFreelancer
            ? const [
                NavigationDestination(
                  icon: Icon(Icons.receipt),
                  label: 'Booking',
                ),
                NavigationDestination(
                  icon: Icon(Icons.add),
                  label: 'Input Jasa',
                ),
                NavigationDestination(
                  icon: Icon(Icons.analytics),
                  label: 'Laporan',
                ),
              ]
            : const [
                NavigationDestination(
                  icon: Icon(Icons.store),
                  label: 'Katalog',
                ),
                NavigationDestination(
                  icon: Icon(Icons.receipt),
                  label: 'Booking',
                ),
                NavigationDestination(
                  icon: Icon(Icons.history),
                  label: 'Riwayat',
                ),
              ],
      ),
    );
  }
}
