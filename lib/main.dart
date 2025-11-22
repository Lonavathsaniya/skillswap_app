import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// Pages
import 'pages/auth_wrapper.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/mentor_dashboard_page.dart';
import 'pages/admin_dashboard_page.dart';
import 'pages/role_selection_page.dart';

// Utilities
import 'utils/default_courses.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await DefaultCourseInitializer.insertDefaultCourses();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "SkillSwap",
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF8E1),
        primarySwatch: Colors.deepPurple,
      ),
      initialRoute: '/auth',
      routes: {
        '/auth': (context) => const AuthWrapper(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/mentor_dashboard': (context) => const MentorDashboardPage(),
        '/admin': (context) => const AdminDashboardPage(),
        '/role': (context) => const RoleSelectionPage(),
      },
    );
  }
}
