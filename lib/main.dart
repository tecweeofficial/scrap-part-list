import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'services/auth_service.dart';
import 'services/cache_service.dart';
import 'services/price_repository.dart';
import 'screens/auth/login_screen.dart';
import 'screens/user/price_list_screen.dart';
import 'screens/admin/admin_editor_screen.dart';
import 'screens/admin/admin_subscription_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    // Firebase options can be initialized via flutterfire CLI
  }
  final cacheService = await CacheService.getInstance();
  runApp(ScrapPriceApp(cacheService: cacheService));
}

class ScrapPriceApp extends StatelessWidget {
  final CacheService cacheService;

  const ScrapPriceApp({super.key, required this.cacheService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Scrap Price',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E3A8A),
          primary: const Color(0xFF1E3A8A),
          secondary: const Color(0xFFF59E0B),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        useMaterial3: true,
      ),
      home: AuthWrapper(cacheService: cacheService),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  final CacheService cacheService;

  const AuthWrapper({super.key, required this.cacheService});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (user == null) {
          return const LoginScreen();
        }

        return RoleRouter(uid: user.uid, cacheService: cacheService);
      },
    );
  }
}

class RoleRouter extends StatefulWidget {
  final String uid;
  final CacheService cacheService;

  const RoleRouter({
    super.key,
    required this.uid,
    required this.cacheService,
  });

  @override
  State<RoleRouter> createState() => _RoleRouterState();
}

class _RoleRouterState extends State<RoleRouter> {
  final PriceRepository _repository = PriceRepository();

  bool _isLoading = true;
  bool _isAdmin = false;

  @override
  void initState() {
    super.initState();
    _checkRole();
  }

  Future<void> _checkRole() async {
    final isAdmin = await _repository.checkIsAdmin(widget.uid);
    if (mounted) {
      setState(() {
        _isAdmin = isAdmin;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_isAdmin) {
      return const AdminShellScreen();
    }

    return PriceListScreen(
      uid: widget.uid,
      cacheService: widget.cacheService,
    );
  }
}

class AdminShellScreen extends StatefulWidget {
  const AdminShellScreen({super.key});

  @override
  State<AdminShellScreen> createState() => _AdminShellScreenState();
}

class _AdminShellScreenState extends State<AdminShellScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    AdminEditorScreen(),
    AdminSubscriptionScreen(),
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
        onDestinationSelected: (idx) {
          setState(() {
            _currentIndex = idx;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.edit_note),
            label: 'Rate Editor',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_alt_outlined),
            label: 'Subscriptions',
          ),
        ],
      ),
    );
  }
}
