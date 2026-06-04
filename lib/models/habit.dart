class Habit {
  final String id;
  String name, icon, colorHex, category;
  List<DateTime> completedDates;
  bool isActive;

  Habit({required this.id, required this.name, this.icon='âœ“',
         this.colorHex='#7F77DD', this.category='General',
         List<DateTime>? completedDates, this.isActive=true})
      : completedDates = completedDates ?? [];

  bool isCompletedToday() {
    final t = DateTime.now();
    return completedDates.any((d) => d.year==t.year && d.month==t.month && d.day==t.day);
  }

  int get currentStreak {
    int s = 0;
    DateTime day = DateTime.now();
    while (true) {
      if (!completedDates.any((d) => d.year==day.year && d.month==day.month && d.day==day.day)) break;
      s++; day = day.subtract(const Duration(days: 1));
    }
    return s;
  }

  Map<String,dynamic> toJson() => {
    'id':id,'name':name,'icon':icon,'colorHex':colorHex,'category':category,'isActive':isActive,
    'completedDates': completedDates.map((d)=>d.toIso8601String()).toList(),
  };
  factory Habit.fromJson(Map<String,dynamic> j) => Habit(
    id:j['id'], name:j['name'], icon:j['icon']??'âœ“', colorHex:j['colorHex']??'#7F77DD',
    category:j['category']??'General', isActive:j['isActive']??true,
    completedDates:(j['completedDates'] as List?)?.map((d)=>DateTime.parse(d)).toList()??[],
  );
}


