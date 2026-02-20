import 'package:hive/hive.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

part 'point.g.dart';

@HiveType(typeId: 0)
class Point extends HiveObject with ChangeNotifier {

  @HiveField(0)
  String? id;

  @HiveField(1)
  String? name;

  @HiveField(2)
  double? lat;

  @HiveField(3)
  double? long;

  @HiveField(4)
  String? date;

  @HiveField(5)
  String? time;

  @HiveField(6)
  String? description;

  @HiveField(7)
  int? user_id;

  @HiveField(8)
  String? project_id;

  @HiveField(9)
  bool isFavorite;

  
  @HiveField(10)
  List<String>? image;


  Point({
    this.id,
    this.name,
    this.lat,
    this.long,
    this.date,
    this.time,
    this.description,
    this.user_id,
    this.project_id,
    this.isFavorite = false,
    this.image,
  });

  void toggleFavorite() {
    isFavorite = !isFavorite;
    save(); 
    notifyListeners();
  }

  void addUrlToImageList(String url) {
    image ??= [];
    image!.add(url);
    save();
  }

  void changeCoordinates(double lat, double long) {
    this.lat = lat;
    this.long = long;
    save();
    notifyListeners();
  }
  
  Map<String, dynamic> toMap() {
  return {
    'project_id': project_id,
    'name': name,
    'lat': lat,
    'long': long,
    'date': date,
    'time': time,
    'description': description,
    'user_id': user_id,
    'isFavorite': isFavorite,
    'image': image,
  };
}
factory Point.fromMap(String id, Map<String, dynamic> map) {
  return Point(
    id: id,
    project_id: map['project_id'],
    name: map['name'],
    lat: (map['lat'] as num?)?.toDouble(),
    long: (map['long'] as num?)?.toDouble(),
    date: map['date'],
    time: map['time'],
    description: map['description'],
    user_id: map['user_id'],
    isFavorite: map['isFavorite'] ?? false,
    image: map['image'] != null
        ? List<String>.from(map['image'])
        : null,
  );
}
}
