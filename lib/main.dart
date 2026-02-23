import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/app_models.dart';
import 'providers/app_providers.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/customer/customer_home_screen.dart';
import 'screens/staff/staff_dashboard_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: PickleZoneApp()));
}

class PickleZoneApp extends ConsumerWidget {
  const PickleZoneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final user = ref.watch(currentUserProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PickleZone',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: mode,
      home: user == null ? const LoginScreen() : _roleHome(user.role),
    );
  }

  Widget _roleHome(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return const AdminDashboardScreen();
      case UserRole.staff:
        return const StaffDashboardScreen();
      case UserRole.customer:
        return const CustomerHomeScreen();
    }
  }
}
