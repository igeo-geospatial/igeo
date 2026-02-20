import 'package:flutter/widgets.dart';
import 'point.dart';

class PointList with ChangeNotifier {
  List<Point> points = [];

  List<Point> get getPoints => points;

  List<Point> getPointsForProject(String projectId) {
    return points.where((point) => point.project_id == projectId).toList();
  }

  List<Point> get favoritePoints =>
      points.where((point) => point.isFavorite).toList();

  void addPoint(Point point) {
    points.add(point);
    notifyListeners();
  }

  void removePoint(String id) {
    points.removeWhere((element) => element.id == id);
    notifyListeners();
  }

  Point getPoint(String pointId, String projectId) {
    return points.firstWhere(
      (point) => point.id == pointId && point.project_id == projectId,
    );
  }

  void togglePointFavorite(String pointId, String projectId) {
    final point = getPoint(pointId, projectId);
    point.isFavorite = !point.isFavorite;
    notifyListeners();
  }

  void clear() {
    points = [];
    notifyListeners();
  }
}
