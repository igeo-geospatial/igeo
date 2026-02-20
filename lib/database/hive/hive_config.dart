import 'package:hive_flutter/hive_flutter.dart';

class HiveConfig {
  static Future<void> init() async {
    // Inicializa o Hive no Flutter
    await Hive.initFlutter();

    // Aqui vamos registrar adapters depois (models Hive)
    // Exemplo:
    // Hive.registerAdapter(PointModelAdapter());

    // Aqui poderemos abrir boxes globais
    // await Hive.openBox('settings');
  }
}
