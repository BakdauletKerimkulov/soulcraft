enum Gender {
  male,
  female;

  String get label => switch (this) {
        male => '👨 Мужской',
        female => '👩 Женский',
      };
}
