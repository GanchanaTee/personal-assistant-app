import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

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

  /// Factory constructor to create a new Vitamin with auto-generated ID
  factory Vitamin.create({
    required String name,
    required String dosage,
    required String frequency,
    required String remaining,
    required String timeToEat,
    String? imageUrl,
  }) {
    return Vitamin(
      id: const Uuid().v4(),
      name: name,
      dosage: dosage,
      frequency: frequency,
      remaining: remaining,
      timeToEat: timeToEat,
      imageUrl: imageUrl,
    );
  }

  @override
  List<Object?> get props => [id, name, dosage, frequency, remaining, timeToEat, imageUrl];
}
