import 'package:equatable/equatable.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';

abstract class VitaminEvent extends Equatable {
  const VitaminEvent();

  @override
  List<Object?> get props => [];
}

class LoadVitamins extends VitaminEvent {}

class AddVitamin extends VitaminEvent {
  final Vitamin vitamin;

  const AddVitamin(this.vitamin);

  @override
  List<Object?> get props => [vitamin];
}

class TakeVitamin extends VitaminEvent {
  final String vitaminId;

  const TakeVitamin(this.vitaminId);

  @override
  List<Object?> get props => [vitaminId];
}
