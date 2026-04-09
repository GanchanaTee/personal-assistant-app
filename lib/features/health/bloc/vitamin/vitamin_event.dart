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

class UpdateVitamin extends VitaminEvent {
  final Vitamin vitamin;

  const UpdateVitamin(this.vitamin);

  @override
  List<Object?> get props => [vitamin];
}

class DeleteVitamin extends VitaminEvent {
  final String id;

  const DeleteVitamin(this.id);

  @override
  List<Object?> get props => [id];
}
