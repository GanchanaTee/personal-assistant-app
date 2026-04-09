import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_assistant_app/core/routes/app_routes.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.medication),
            title: const Text('My Vitamins'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              context.push(AppRoutes.vitamins);
            },
          ),
        ],
      ),
    );
  }
}
