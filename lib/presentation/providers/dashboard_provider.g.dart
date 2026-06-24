// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(obtenerReportePagos)
final obtenerReportePagosProvider = ObtenerReportePagosFamily._();

final class ObtenerReportePagosProvider
    extends
        $FunctionalProvider<
          AsyncValue<PagosModel>,
          PagosModel,
          FutureOr<PagosModel>
        >
    with $FutureModifier<PagosModel>, $FutureProvider<PagosModel> {
  ObtenerReportePagosProvider._({
    required ObtenerReportePagosFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'obtenerReportePagosProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$obtenerReportePagosHash();

  @override
  String toString() {
    return r'obtenerReportePagosProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PagosModel> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<PagosModel> create(Ref ref) {
    final argument = this.argument as int;
    return obtenerReportePagos(ref, anio: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ObtenerReportePagosProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$obtenerReportePagosHash() =>
    r'8bfb6894654b77906c1582d40033c37d7ea785a1';

final class ObtenerReportePagosFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PagosModel>, int> {
  ObtenerReportePagosFamily._()
    : super(
        retry: null,
        name: r'obtenerReportePagosProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ObtenerReportePagosProvider call({required int anio}) =>
      ObtenerReportePagosProvider._(argument: anio, from: this);

  @override
  String toString() => r'obtenerReportePagosProvider';
}
