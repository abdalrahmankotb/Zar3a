import 'package:zar3a/features/my_plants/data/data_source/plants_source.dart';

import '../model/plant_model.dart';

class PlantsRepository {
  PlantsRepository(this._source);

  final PlantsDemoSource _source;

  Future<List<PlantModel>> getPlants() => _source.fetchPlants();
}
