import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_assistant_app/core/routes/app_routes.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_event.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_state.dart';
import 'package:personal_assistant_app/features/health/presentation/widgets/vitamins_card.dart';

class VitaminsScreen extends StatefulWidget {
  const VitaminsScreen({super.key});

  @override
  State<VitaminsScreen> createState() => _VitaminsScreenState();
}

class _VitaminsScreenState extends State<VitaminsScreen> {
  @override
  void initState() {
    super.initState();
    // Load vitamins when screen initializes
    context.read<VitaminBloc>().add(LoadVitamins());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Vitamins')),
      body: BlocBuilder<VitaminBloc, VitaminState>(
        builder: (context, state) {
          if (state is VitaminLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is VitaminLoaded) {
            if (state.vitamins.isEmpty) {
              return const Center(child: Text('No vitamins added yet'));
            }
            return ListView(
              children: state.vitamins.map((vitamin) {
                return VitaminsCard(vitamin: vitamin);
              }).toList(),
            );
          } else if (state is VitaminError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('No vitamins'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(AppRoutes.addVitamin);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
