import 'package:hive/hive.dart';

part 'model_hive.g.dart';

@HiveType(typeId: 0)
class Person {
  @HiveField(0)
  String name;

  @HiveField(1)
  int age;

  @HiveField(2)
  String phone;

  @HiveField(3)
  String? imagePath;
  @HiveField(4)
  int? colorValue;

  Person({
    required this.name,
    required this.age,
    required this.phone,
    this.imagePath,
    this.colorValue,
  });
}
