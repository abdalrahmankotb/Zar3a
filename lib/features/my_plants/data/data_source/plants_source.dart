import '../model/plant_model.dart';

class PlantsDemoSource {
  Future<List<PlantModel>> fetchPlants() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const [
      PlantModel(id: '1', name: 'الطماطم', category: 'خضروات مثمرة', placement: PlantPlacement.outdoor, lastCare: 'اليوم'),
      PlantModel(id: '2', name: 'الريحان', category: 'نبات عطري', placement: PlantPlacement.indoor, lastCare: 'منذ يومين'),
      PlantModel(id: '3', name: 'القمح', category: 'محاصيل حقلية', placement: PlantPlacement.outdoor, lastCare: 'منذ أسبوع'),
      PlantModel(id: '4', name: 'الورد', category: 'نبات زينة', placement: PlantPlacement.outdoor, lastCare: 'منذ 3 أيام'),
      PlantModel(id: '5', name: 'النعناع', category: 'نبات عطري', placement: PlantPlacement.indoor, lastCare: 'منذ 3 أيام'),
      PlantModel(id: '6', name: 'الذرة', category: 'محاصيل حقلية', placement: PlantPlacement.outdoor, lastCare: 'منذ أسبوع'),
      PlantModel(id: '7', name: 'الخس', category: 'خضروات ورقية', placement: PlantPlacement.outdoor, lastCare: 'منذ 5 أيام', needsCare: true),
      PlantModel(id: '8', name: 'الفلفل الحلو', category: 'خضروات مثمرة', placement: PlantPlacement.outdoor, lastCare: 'اليوم'),
    ];
  }
}
