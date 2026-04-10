import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class VitaminIntake extends Equatable {
  final String id;
  final String vitaminId;
  final DateTime takenAt;

  const VitaminIntake({
    required this.id,
    required this.vitaminId,
    required this.takenAt,
  });

  /// Factory constructor to create a new intake record
  factory VitaminIntake.create({
    required String vitaminId,
  }) {
    return VitaminIntake(
      id: const Uuid().v4(),
      vitaminId: vitaminId,
      takenAt: DateTime.now(),
    );
  }

  /// Check if this intake was today
  bool get isToday {
    final now = DateTime.now();
    return takenAt.year == now.year &&
        takenAt.month == now.month &&
        takenAt.day == now.day;
  }

  @override
  List<Object?> get props => [id, vitaminId, takenAt];
}
