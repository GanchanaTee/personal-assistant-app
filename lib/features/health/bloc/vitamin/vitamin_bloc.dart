import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_event.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_state.dart';
import 'package:personal_assistant_app/features/health/data/repositories/vitamin_repository.dart';

class VitaminBloc extends Bloc<VitaminEvent, VitaminState> {
  final VitaminRepository repository;

  VitaminBloc(this.repository) : super(VitaminInitial()) {
    on<LoadVitamins>(_onLoadVitamins);
    on<AddVitamin>(_onAddVitamin);
  }

  void _onLoadVitamins(LoadVitamins event, Emitter<VitaminState> emit) {
    emit(VitaminLoading());
    try {
      final vitamins = repository.getVitamins();
      emit(VitaminLoaded(vitamins));
    } catch (e) {
      emit(VitaminError(e.toString()));
    }
  }

  void _onAddVitamin(AddVitamin event, Emitter<VitaminState> emit) {
    emit(VitaminLoading());
    try {
      repository.addVitamin(event.vitamin);
      final vitamins = repository.getVitamins();
      emit(VitaminLoaded(vitamins));
    } catch (e) {
      emit(VitaminError(e.toString()));
    }
  }
}
