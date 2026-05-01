import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/shop_viewmodel.dart';
import 'viewmodels/cart_viewmodel.dart';
import 'viewmodels/notification_viewmodel.dart';
import 'views/auth/login_view.dart';
import 'views/main_layout_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://iidsvmifipyzkxiyhwup.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImlpZHN2bWlmaXB5emt4aXlod3VwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzc2NjIxMjksImV4cCI6MjA5MzIzODEyOX0.RUiwHHTCNmgWrNfzJkaeSz978EvHGPW_vgBgCMai8oc',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ShopViewModel()),
        ChangeNotifierProvider(create: (_) => CartViewModel()),
        ChangeNotifierProvider(create: (_) => NotificationViewModel()),
      ],
      child: const LokalApp(),
    ),
  );
}

class LokalApp extends StatefulWidget {
  const LokalApp({super.key});

  @override
  State<LokalApp> createState() => _LokalAppState();
}

class _LokalAppState extends State<LokalApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lokal - Local brands, global style',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Consumer<AuthViewModel>(
        builder: (context, auth, child) {
          if (auth.isAuthenticated) {
            return const MainLayoutView();
          } else {
            return const LoginView();
          }
        },
      ),
    );
  }
}
