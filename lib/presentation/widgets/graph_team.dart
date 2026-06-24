import 'dart:ui';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:information_app/presentation/providers/dashboard_provider.dart';

class GraphTeam extends ConsumerWidget {
  const GraphTeam({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int selectedYear = DateTime.now().year;
    final reporteAsync = ref.watch(obtenerReportePagosProvider(anio: selectedYear));

    return reporteAsync.when(
      data: (reporte) {
        // Convertir pagos del API a FlSpots
        final spots = reporte.pagos.map((pago) {
          return FlSpot(
            (pago.mes - 1).toDouble(),
            pago.totalPagadoMensual.toDouble(),
          );
        }).toList();

        // Si no hay datos, usar valores por defecto para evitar errores
        if (spots.isEmpty) {
          return Center(
            child: Text(
              'No hay datos para este año',
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        // Calcular maxY dinámicamente con margen superior (múltiplos de 5000)
        double maxValue = spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);
        double maxWithMargin = maxValue * 1.15; // Agregar 15% de margen
        double maxY = ((maxWithMargin / 5000).ceil() * 5000).toDouble();
        if (maxY < 10000) maxY = 10000;

        return Padding(
          padding: const EdgeInsets.all(7.0),
          child: Align(
            alignment: Alignment.topCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  //height: 390,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: .4),
                      width: 1.5,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(12, 24, 18, 12),
                    child: LineChart(
                      LineChartData(
                        minX: 0,
                        maxX: 11,
                        minY: 0,
                        maxY: maxY,
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: true,
                          horizontalInterval: maxY / 5,
                          verticalInterval: 1,
                        getDrawingHorizontalLine: (value) {
                          return FlLine(
                            color: Colors.white.withValues(alpha: .1),
                            strokeWidth: 1,
                          );
                        },
                        getDrawingVerticalLine: (value) {
                          return FlLine(
                            color: Colors.white.withValues(alpha: .1),
                            strokeWidth: 1,
                          );
                        },
                      ),
                      borderData: FlBorderData(
                        show: true,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: .3),
                          width: 1,
                        ),
                      ),
                      titlesData: FlTitlesData(
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                value.toInt().toString(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              );
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              final labels = {
                                0: 'ENE',
                                1: 'FEB',
                                2: 'MAR',
                                3: 'ABR',
                                4: 'MAY',
                                5: 'JUN',
                                6: 'JUL',
                                7: 'AGO',
                                8: 'SEP',
                                9: 'OCT',
                                10: 'NOV',
                                11: 'DIC',
                              };
                              return SideTitleWidget(
                                meta: meta,
                                child: Transform.rotate(
                                  angle: -0.785398, // -45 grados en radianes
                                  child: Text(
                                    labels[value.toInt()] ?? '',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10, // Más pequeño
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          barWidth: 5,
                          gradient: LinearGradient(
                            colors: [
                              Color(0xffFFD700), // Dorado brillante
                              Color(0xffFF6B9D), // Rosa brillante
                            ],
                          ),
                          dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, percent, barData, index) {
                              return FlDotCirclePainter(
                                radius: 4,
                                color: Colors.white,
                                strokeWidth: 2,
                                strokeColor: Color(0xffFF6B9D),
                              );
                            },
                          ),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              colors: [
                                Color(
                                  0xffFFD700,
                                ).withValues(alpha: 0.3), // Dorado transparente
                                Color(
                                  0xffFF6B9D,
                                ).withValues(alpha: 0.3), // Rosa transparente
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      },
      loading: () => Padding(
        padding: const EdgeInsets.all(7.0),
        child: Align(
          alignment: Alignment.topCenter,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                //height: 390,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: .4),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      error: (error, stack) => Padding(
        padding: const EdgeInsets.all(7.0),
        child: Align(
          alignment: Alignment.topCenter,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                //height: 390,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: .4),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Error al cargar datos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
