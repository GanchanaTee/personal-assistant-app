import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';
import 'package:personal_assistant_app/features/health/data/models/vitamin_model.dart';
import 'package:personal_assistant_app/features/health/data/repositories/vitamin_repository.dart';

class VitaminRepositoryImpl implements VitaminRepository {
  // Internal storage uses Models (Data Layer)
  final List<VitaminModel> _vitaminModels = [
    VitaminModel(
      id: '1',
      name: 'Vitamin D',
      dosage: '1000 IU',
      frequency: 'Daily',
      remaining: '25/30',
      timeToEat: 'After breakfast',
      imageUrl: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=200&h=200&fit=crop',
    ),
    VitaminModel(
      id: '2',
      name: 'Vitamin C',
      dosage: '500 mg',
      frequency: 'Daily',
      remaining: '10/20',
      timeToEat: 'Before lunch',
      imageUrl: 'https://images.unsplash.com/photo-1629016954821-a673bd47293c?w=200&h=200&fit=crop',
    ),
    VitaminModel(
      id: '3',
      name: 'Omega-3',
      dosage: '1000 mg',
      frequency: 'Daily',
      remaining: '5/60',
      timeToEat: 'After dinner',
      imageUrl: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=200&h=200&fit=crop',
    ),
  ];

  @override
  List<Vitamin> getVitamins() {
    // Model → Entity conversion (Data Layer → Business Layer)
    return _vitaminModels.map((model) => model.toEntity()).toList();
  }

  @override
  Vitamin? getVitaminById(String id) {
    try {
      final model = _vitaminModels.firstWhere((vitamin) => vitamin.id == id);
      return model.toEntity();
    } catch (e) {
      return null;
    }
  }

  @override
  void addVitamin(Vitamin vitamin) {
    // Entity → Model conversion (Business Layer → Data Layer)
    _vitaminModels.add(VitaminModel.fromEntity(vitamin));
  }

  @override
  void updateVitamin(Vitamin vitamin) {
    final index = _vitaminModels.indexWhere((v) => v.id == vitamin.id);
    if (index != -1) {
      // Entity → Model conversion
      _vitaminModels[index] = VitaminModel.fromEntity(vitamin);
    }
  }

  @override
  void deleteVitamin(String id) {
    _vitaminModels.removeWhere((model) => model.id == id);
  }

  // Additional methods for API communication (future use)
  VitaminModel getVitaminModelById(String id) {
    return _vitaminModels.firstWhere((model) => model.id == id);
  }

  // Example: Fetch from API
  // Future<void> fetchFromApi() async {
  //   final response = await http.get('/api/vitamins');
  //   final List<dynamic> json = jsonDecode(response.body);
  //   _vitaminModels = json.map((j) => VitaminModel.fromJson(j)).toList();
  // }

  // Example: Send to API
  // Future<void> sendToApi(Vitamin vitamin) async {
  //   final model = VitaminModel.fromEntity(vitamin);
  //   await http.post('/api/vitamins', body: model.toJson());
  // }
}
