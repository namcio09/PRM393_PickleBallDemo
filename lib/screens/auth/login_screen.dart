import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/app_models.dart';
import '../../providers/app_providers.dart';
import '../../services/mock_data.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedRole = ref.watch(selectedLoginRoleProvider);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFE9FFF2), Color(0xFFEFFFFD), Color(0xFFF8F9FA)]),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(radius: 42, backgroundImage: const AssetImage('asset/images/banner.jpg'), backgroundColor: Colors.white),
                    const SizedBox(height: 12),
                    const Text('PickleZone', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
                    const SizedBox(height: 12),
                    TextField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<UserRole>(
                      initialValue: selectedRole,
                      decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Role'),
                      items: UserRole.values
                          .map((role) => DropdownMenuItem(value: role, child: Text(role.name.toUpperCase())))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          ref.read(selectedLoginRoleProvider.notifier).state = value;
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          final found = MockData.users.where((u) {
                            return u.email == emailCtrl.text.trim() && u.password == passCtrl.text.trim() && u.role == selectedRole;
                          }).toList();
                          if (found.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sai thong tin dang nhap')));
                            return;
                          }
                          ref.read(currentUserProvider.notifier).state = found.first;
                        },
                        child: const Text('Login'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('Demo account: admin/staff/customer @picklezone.com | 123456'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
