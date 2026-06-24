class PagosModel {
    final List<Pago> pagos;
    final int totalPagadoRecaudado;

    PagosModel({
        required this.pagos,
        required this.totalPagadoRecaudado,
    });

    factory PagosModel.fromJson(Map<String, dynamic> json) => PagosModel(
        pagos: List<Pago>.from(json["pagos"].map((x) => Pago.fromJson(x))),
        totalPagadoRecaudado: json["totalPagadoRecaudado"],
    );

    Map<String, dynamic> toJson() => {
        "pagos": List<dynamic>.from(pagos.map((x) => x.toJson())),
        "totalPagadoRecaudado": totalPagadoRecaudado,
    };
}

class Pago {
    final int mes;
    final int anio;
    final int totalPagadoMensual;

    Pago({
        required this.mes,
        required this.anio,
        required this.totalPagadoMensual,
    });

    factory Pago.fromJson(Map<String, dynamic> json) => Pago(
        mes: json["mes"],
        anio: json["anio"],
        totalPagadoMensual: json["totalPagadoMensual"],
    );

    Map<String, dynamic> toJson() => {
        "mes": mes,
        "anio": anio,
        "totalPagadoMensual": totalPagadoMensual,
    };
}
