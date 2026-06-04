class FoodEntry {
  final String id;
  String name, mealType;
  int calories;
  double proteins, carbs, fats;
  DateTime date;

  FoodEntry({required this.id, required this.name, required this.mealType,
             required this.calories, this.proteins=0, this.carbs=0, this.fats=0,
             required this.date});

  Map<String,dynamic> toJson() => {
    'id':id,'name':name,'mealType':mealType,'calories':calories,
    'proteins':proteins,'carbs':carbs,'fats':fats,'date':date.toIso8601String(),
  };
  factory FoodEntry.fromJson(Map<String,dynamic> j) => FoodEntry(
    id:j['id'], name:j['name'], mealType:j['mealType'], calories:j['calories'],
    proteins:(j['proteins']??0).toDouble(), carbs:(j['carbs']??0).toDouble(),
    fats:(j['fats']??0).toDouble(), date:DateTime.parse(j['date']),
  );
}


