import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'core/config/supabase_config.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_text_styles.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/responsive.dart';
import 'core/widgets/floating_pill_nav.dart';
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
    final activeIndex = _currentIndex.clamp(0, screens.length - 1);
    final navSideInset = Responsive.isCompact(context) ? 12.0 : 16.0;

    final navItems = isFreelancer
        ? const [
            FloatingNavItem(
              icon: Icons.receipt_long_outlined,
              activeIcon: Icons.receipt_long,
              label: 'Booking',
            ),
            FloatingNavItem(
              icon: Icons.add_box_outlined,
              activeIcon: Icons.add_box,
              label: 'Input Jasa',
            ),
            FloatingNavItem(
              icon: Icons.analytics_outlined,
              activeIcon: Icons.analytics,
              label: 'Laporan',
            ),
          ]
        : const [
            FloatingNavItem(
              icon: Icons.storefront_outlined,
              activeIcon: Icons.storefront,
              label: 'Katalog',
            ),
            FloatingNavItem(
              icon: Icons.receipt_long_outlined,
              activeIcon: Icons.receipt_long,
              label: 'Booking',
            ),
            FloatingNavItem(
              icon: Icons.history_outlined,
              activeIcon: Icons.history,
              label: 'Riwayat',
            ),
          ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isFreelancer ? 'mKarya (Freelancer)' : 'mKarya (Client)',
          style: AppTextStyles.section,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.soft,
                foregroundColor: AppColors.ink,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                auth.toggleRole();
                setState(() => _currentIndex = 0);
              },
              icon: Icon(
                isFreelancer ? Icons.person_outline : Icons.work_outline,
                size: 16,
              ),
              label: Text(
                isFreelancer ? 'Ke Client' : 'Ke Freelancer',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(child: screens[activeIndex]),
          Positioned(
            left: navSideInset,
            right: navSideInset,
            bottom: 12,
            child: SafeArea(
              top: false,
              child: Center(
                child: FloatingPillNav(
                  items: navItems,
                  currentIndex: activeIndex,
                  onTap: (i) {
                    if (i == 2) context.read<ReportProvider>().generateReport();
                    setState(() => _currentIndex = i);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
