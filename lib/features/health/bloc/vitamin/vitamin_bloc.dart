import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_event.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_state.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin_intake.dart';
import 'package:personal_assistant_app/features/health/data/repositories/vitamin_intake_repository.dart';
import 'package:personal_assistant_app/features/health/data/repositories/vitamin_repository.dart';

class VitaminBloc extends Bloc<VitaminEvent, VitaminState> {
  final VitaminRepository repository;
  final VitaminIntakeRepository intakeRepository;

  VitaminBloc(this.repository, this.intakeRepository) : super(VitaminInitial()) {
    on<LoadVitamins>(_onLoadVitamins);
    on<AddVitamin>(_onAddVitamin);
    on<TakeVitamin>(_onTakeVitamin);
  }

  void _onLoadVitamins(LoadVitamins event, Emitter<VitaminState> emit) {
    emit(VitaminLoading());
    try {
      final vitamins = repository.getVitamins();
      final todayIntakes = intakeRepository.getTodayIntakes();
      emit(VitaminLoaded(vitamins, todayIntakes));
    } catch (e) {
      emit(VitaminError(e.toString()));
    }
  }

  void _onAddVitamin(AddVitamin event, Emitter<VitaminState> emit) {
    emit(VitaminLoading());
    try {
      repository.addVitamin(event.vitamin);
      final vitamins = repository.getVitamins();
      final todayIntakes = intakeRepository.getTodayIntakes();
      emit(VitaminLoaded(vitamins, todayIntakes));
    } catch (e) {
      emit(VitaminError(e.toString()));
    }
  }

  void _onTakeVitamin(TakeVitamin event, Emitter<VitaminState> emit) {
    emit(VitaminLoading());
    try {
      final intake = VitaminIntake.create(vitaminId: event.vitaminId);
      intakeRepository.recordIntake(intake);
      final vitamins = repository.getVitamins();
      final todayIntakes = intakeRepository.getTodayIntakes();
      emit(VitaminLoaded(vitamins, todayIntakes));
    } catch (e) {
      emit(VitaminError(e.toString()));
    }
  }
}
