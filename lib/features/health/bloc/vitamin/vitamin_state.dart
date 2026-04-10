import 'package:equatable/equatable.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin_intake.dart';

abstract class VitaminState extends Equatable {
  const VitaminState();

  @override
  List<Object?> get props => [];
}

class VitaminInitial extends VitaminState {}

class VitaminLoading extends VitaminState {}

class VitaminLoaded extends VitaminState {
  final List<Vitamin> vitamins;
  final List<VitaminIntake> todayIntakes;

  const VitaminLoaded(this.vitamins, [this.todayIntakes = const []]);

  @override
  List<Object?> get props => [vitamins, todayIntakes];
}

class VitaminError extends VitaminState {
  final String message;

  const VitaminError(this.message);

  @override
  List<Object?> get props => [message];
}
