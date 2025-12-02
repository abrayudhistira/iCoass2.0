import 'package:flutter/material.dart';
import 'package:icoass/core/providers/authProviders.dart';
import 'package:icoass/pages/auth/login.dart';
import 'package:icoass/pages/auth/register.dart';
import 'package:icoass/pages/dashboard/dashboard.dart';
import 'package:icoass/pages/lokasi/lokasi.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  // Pastikan Flutter Widgets binding sudah diinisialisasi
  WidgetsFlutterBinding.ensureInitialized(); 
  await initializeDateFormatting('id_ID', null);
  runApp(
    // Daftarkan AuthProvider di tingkat tertinggi
    ChangeNotifierProvider(
      create: (context) => AuthProvider()..checkLoginStatus(), // ⚠️ Langsung panggil checkLoginStatus
      child: const MyApp(),
    ),
  );
}
class LoggingNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    debugPrint('[NAV] PUSH: ${route.settings.name}');
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    debugPrint('[NAV] POP: ${route.settings.name}');
  }

  @override
  void didRemove(Route route, Route? previousRoute) {
    debugPrint('[NAV] REMOVE: ${route.settings.name}');
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    debugPrint('[NAV] REPLACE: ${oldRoute?.settings.name} -> ${newRoute?.settings.name}');
  }
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iCoass',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        fontFamily: 'Poppins'
        ),
      // Gunakan Consumer untuk menangani navigasi otomatis
      home: const LoginScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const BottomNavigationBarExample(),
        '/register': (context) => const RegisterScreen(),
        '/lokasi' : (context) => const LokasiPage(),
      },
      navigatorObservers: [LoggingNavigatorObserver()],
    );
  }
}