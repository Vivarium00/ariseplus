class Goal {
  final String id;
  String title, description, category;
  double progress;
  DateTime createdAt;
  DateTime? deadline;
  bool isCompleted;

  Goal({required this.id, required this.title, this.description='',
        this.progress=0.0, required this.createdAt, this.deadline,
        this.category='Personal', this.isCompleted=false});

  Map<String,dynamic> toJson() => {
    'id':id,'title':title,'description':description,'progress':progress,
    'createdAt':createdAt.toIso8601String(),'deadline':deadline?.toIso8601String(),
    'category':category,'isCompleted':isCompleted,
  };
  factory Goal.fromJson(Map<String,dynamic> j) => Goal(
    id:j['id'], title:j['title'], description:j['description']??'',
    progress:(j['progress']??0.0).toDouble(), createdAt:DateTime.parse(j['createdAt']),
    deadline: j['deadline']!=null ? DateTime.parse(j['deadline']) : null,
    category:j['category']??'Personal', isCompleted:j['isCompleted']??false,
  );
}


