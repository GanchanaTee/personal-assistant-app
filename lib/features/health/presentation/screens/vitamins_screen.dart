import 'package:flutter/material.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';
import 'package:personal_assistant_app/features/health/presentation/widgets/vitamins_card.dart';

class VitaminsScreen extends StatelessWidget {
  const VitaminsScreen({super.key});

  static const List<Vitamin> _vitamins = [
    Vitamin(
      name: 'Vitamin D',
      dosage: '1000 IU',
      frequency: 'Daily',
      remaining: '25/30',
      timeToEat: 'After breakfast',
      imageUrl:
          'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=200&h=200&fit=crop',
    ),
    Vitamin(
      name: 'Vitamin C',
      dosage: '500 mg',
      frequency: 'Daily',
      remaining: '10/20',
      timeToEat: 'Before lunch',
      imageUrl:
          'https://images.unsplash.com/photo-1629016954821-a673bd47293c?w=200&h=200&fit=crop',
    ),
    Vitamin(
      name: 'Omega-3',
      dosage: '1000 mg',
      frequency: 'Daily',
      remaining: '5/60',
      timeToEat: 'After dinner',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Vitamins')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: _vitamins.map((vitamin) {
                return VitaminsCard(vitamin: vitamin);
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: FloatingActionButton.extended(
                onPressed: () {
                  // TODO: Add vitamin functionality
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Vitamin'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
