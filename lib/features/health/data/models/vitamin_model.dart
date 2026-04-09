import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';

class VitaminModel {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final String remaining;
  final String timeToEat;
  final String? imageUrl;

  VitaminModel({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.remaining,
    required this.timeToEat,
    this.imageUrl,
  });

  // From JSON (API → Model)
  factory VitaminModel.fromJson(Map<String, dynamic> json) {
    return VitaminModel(
      id: json['id'] as String,
      name: json['name'] as String,
      dosage: json['dosage'] as String,
      frequency: json['frequency'] as String,
      remaining: json['remaining'] as String,
      timeToEat: json['time_to_eat'] as String,
      imageUrl: json['image_url'] as String?,
    );
  }

  // To JSON (Model → API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'frequency': frequency,
      'remaining': remaining,
      'time_to_eat': timeToEat,
      'image_url': imageUrl,
    };
  }

  // Model → Entity
  Vitamin toEntity() {
    return Vitamin(
      id: id,
      name: name,
      dosage: dosage,
      frequency: frequency,
      remaining: remaining,
      timeToEat: timeToEat,
      imageUrl: imageUrl,
    );
  }

  // Entity → Model
  factory VitaminModel.fromEntity(Vitamin entity) {
    return VitaminModel(
      id: entity.id,
      name: entity.name,
      dosage: entity.dosage,
      frequency: entity.frequency,
      remaining: entity.remaining,
      timeToEat: entity.timeToEat,
      imageUrl: entity.imageUrl,
    );
  }
}
