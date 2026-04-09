import 'package:flutter_test/flutter_test.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_bloc.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_event.dart';
import 'package:personal_assistant_app/features/health/bloc/vitamin/vitamin_state.dart';
import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';
import 'package:personal_assistant_app/features/health/data/repositories/vitamin_repository.dart';

class MockVitaminRepository implements VitaminRepository {
  final List<Vitamin> _vitamins = [];

  @override
  List<Vitamin> getVitamins() => List.unmodifiable(_vitamins);

  @override
  Vitamin? getVitaminById(String id) {
    try {
      return _vitamins.firstWhere((v) => v.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  void addVitamin(Vitamin vitamin) {
    _vitamins.add(vitamin);
  }

  @override
  void updateVitamin(Vitamin vitamin) {
    final index = _vitamins.indexWhere((v) => v.id == vitamin.id);
    if (index != -1) {
      _vitamins[index] = vitamin;
    }
  }

  @override
  void deleteVitamin(String id) {
    _vitamins.removeWhere((v) => v.id == id);
  }
}

void main() {
  late MockVitaminRepository repository;
  late VitaminBloc bloc;

  setUp(() {
    repository = MockVitaminRepository();
    bloc = VitaminBloc(repository);
  });

  tearDown(() {
    bloc.close();
  });

  final testVitamin = const Vitamin(
    id: 'test-id-1',
    name: 'Vitamin D3',
    dosage: '1000 IU',
    frequency: 'Once daily',
    remaining: '30/60',
    timeToEat: 'With breakfast',
  );

  group('VitaminBloc', () {
    group('Initial State', () {
      test('should have VitaminInitial as initial state', () {
        expect(bloc.state, isA<VitaminInitial>());
      });
    });

    group('LoadVitamins', () {
      test(
        'should emit [VitaminLoading, VitaminLoaded] when loading succeeds',
        () {
          // Arrange
          repository.addVitamin(testVitamin);

          // Assert later
          final expected = [
            VitaminLoading(),
            VitaminLoaded([testVitamin]),
          ];

          expectLater(bloc.stream, emitsInOrder(expected));

          // Act
          bloc.add(LoadVitamins());
        },
      );

      test('should emit empty list when no vitamins exist', () {
        final expected = [VitaminLoading(), VitaminLoaded([])];

        expectLater(bloc.stream, emitsInOrder(expected));

        bloc.add(LoadVitamins());
      });
    });

    group('AddVitamin', () {
      test(
        'should emit [VitaminLoading, VitaminLoaded] when adding succeeds',
        () {
          final expected = [
            VitaminLoading(),
            VitaminLoaded([testVitamin]),
          ];

          expectLater(bloc.stream, emitsInOrder(expected));

          bloc.add(AddVitamin(testVitamin));
        },
      );

      test('should add vitamin to repository', () async {
        bloc.add(AddVitamin(testVitamin));

        // Wait for bloc to finish processing (skip initial state, wait for loaded)
        await bloc.stream.skip(1).first;

        expect(repository.getVitamins(), contains(testVitamin));
      });

      test('should add multiple vitamins correctly', () {
        final vitamin2 = const Vitamin(
          id: 'test-id-2',
          name: 'Vitamin C',
          dosage: '500mg',
          frequency: 'Twice daily',
          remaining: '20/60',
          timeToEat: 'After meals',
        );

        bloc.add(AddVitamin(testVitamin));
        bloc.add(AddVitamin(vitamin2));

        final expectedStates = [
          VitaminLoading(),
          VitaminLoaded([testVitamin]),
          VitaminLoading(),
          VitaminLoaded([testVitamin, vitamin2]),
        ];

        expectLater(bloc.stream, emitsInOrder(expectedStates));
      });
    });
  });
}
