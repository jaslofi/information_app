

import 'package:flutter_dotenv/flutter_dotenv.dart';

class Enviroment {

  static String ultimaUrl = dotenv.env['URL_ULTIMATE'] ?? 'No hay api key';
}