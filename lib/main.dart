import 'package:flutter/material.dart';
import 'database/db_helper.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/books/book_list_screen.dart';
import 'screens/history/history_screen.dart';
import 'screens/welcome_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DBHelper.database();

  runApp(const SmartLibraryApp());
}

class SmartLibraryApp extends StatelessWidget {
  const SmartLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartLibrary',

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        primaryColor: const Color(0xFF4A6CF7),
      ),

      initialRoute: '/welcome',

      routes: {
        '/register': (context) => const RegisterScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/books': (context) => BookListScreen(),
        '/history': (context) => const HistoryScreen(),
        '/welcome': (context) => const WelcomeScreen(),
      },
    );
  }
}
