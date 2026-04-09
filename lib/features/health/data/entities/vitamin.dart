import 'package:equatable/equatable.dart';

class Vitamin extends Equatable {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final String remaining;
  final String timeToEat;
  final String? imageUrl;

  const Vitamin({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.remaining,
    required this.timeToEat,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, dosage, frequency, remaining, timeToEat, imageUrl];
}
