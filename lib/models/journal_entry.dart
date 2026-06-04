class JournalEntry {
  final String id;
  String content, mood;
  DateTime date;
  List<String> tags;

  JournalEntry({required this.id, required this.content, this.mood='ðŸ˜Š',
                required this.date, List<String>? tags}) : tags = tags ?? [];

  Map<String,dynamic> toJson() => {
    'id':id,'content':content,'mood':mood,'date':date.toIso8601String(),'tags':tags,
  };
  factory JournalEntry.fromJson(Map<String,dynamic> j) => JournalEntry(
    id:j['id'], content:j['content'], mood:j['mood']??'ðŸ˜Š',
    date:DateTime.parse(j['date']), tags:List<String>.from(j['tags']??[]),
  );
}


