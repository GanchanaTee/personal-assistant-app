import 'package:equatable/equatable.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';

abstract class VitaminState extends Equatable {
  const VitaminState();

  @override
  List<Object?> get props => [];
}

class VitaminInitial extends VitaminState {}

class VitaminLoading extends VitaminState {}

class VitaminLoaded extends VitaminState {
  final List<Vitamin> vitamins;

  const VitaminLoaded(this.vitamins);

  @override
  List<Object?> get props => [vitamins];
}

class VitaminError extends VitaminState {
  final String message;

  const VitaminError(this.message);

  @override
  List<Object?> get props => [message];
}
