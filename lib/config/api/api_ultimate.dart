import 'package:dio/dio.dart';
import 'package:information_app/config/constants/enviroment.dart';

class ApiUltimate {
  final dio = Dio(BaseOptions(baseUrl: Enviroment.ultimaUrl));

  Future getApi(String path) async {
    try {
      final resp = await dio.get(path);

      return resp.data;
    } on DioException catch (e) {
      if (e.response != null) {
        final statusCode = e.response!.statusCode ?? 0;
        String message;

        switch (statusCode) {
          case 400:
            message = 'Solicitud incorrecta. Verifica los datos enviados';
            break;
          case 500:
            message = 'Error en el servidor. Intenta más tarde';
            break;
          default:
            message = 'Error en la petición';
        }

        throw message;
      }
      throw DioException(
        requestOptions: e.requestOptions,
        message: 'Error de conexión',
      );
    }
  }
}
