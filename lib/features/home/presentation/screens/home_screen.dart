import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_event.dart';
import 'package:personal_assistant_app/features/home/presentation/widgets/todays_vitamins_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<VitaminBloc>().add(LoadVitamins());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [SliverToBoxAdapter(child: const TodaysVitaminsWidget())],
      ),
    );
  }
}
