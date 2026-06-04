class UserModel {
  String name, email, avatarEmoji;
  int calorieGoal;
  DateTime createdAt;

  UserModel({required this.name, required this.email,
             this.avatarEmoji='ðŸ§‘', this.calorieGoal=2000,
             required this.createdAt});

  Map<String,dynamic> toJson() => {
    'name':name,'email':email,'avatarEmoji':avatarEmoji,
    'calorieGoal':calorieGoal,'createdAt':createdAt.toIso8601String(),
  };
  factory UserModel.fromJson(Map<String,dynamic> j) => UserModel(
    name:j['name'], email:j['email'], avatarEmoji:j['avatarEmoji']??'ðŸ§‘',
    calorieGoal:j['calorieGoal']??2000, createdAt:DateTime.parse(j['createdAt']),
  );
}


