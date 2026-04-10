import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_bloc.dart';
import 'package:personal_assistant_app/features/health/data/repositories/vitamin_intake_repository_impl.dart';
import 'package:personal_assistant_app/features/health/data/repositories/vitamin_repository_impl.dart';

class VitaminBlocProvider {
  static BlocProvider<VitaminBloc> provide() {
    return BlocProvider<VitaminBloc>(
      create: (context) =>
          VitaminBloc(VitaminRepositoryImpl(), VitaminIntakeRepositoryImpl()),
    );
  }
}
