import 'package:information_app/config/api/api_ultimate.dart';
import 'package:information_app/config/models/pago_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_provider.g.dart';

@riverpod
Future<PagosModel> obtenerReportePagos(
  Ref ref, {
  required int anio,
}) async {

  final api = ApiUltimate();
  try {
    final data = await api.getApi('/pagos/reporte/equipo?anio=$anio');
    return PagosModel.fromJson(data);
  } catch (e, stack) {
    rethrow;
  }
}
