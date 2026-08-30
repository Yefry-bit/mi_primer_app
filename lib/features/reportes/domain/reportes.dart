import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:mi_primer_app/core/json.dart';
import 'package:mi_primer_app/features/reportes/domain/estado_reporte.dart';
import 'package:mi_primer_app/features/reportes/domain/ubicacion.dart';

part 'reportes.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class Reporte with _$Reporte {
  const factory Reporte({
    required String id,
    required String titulo, 
    required String descripcion,
    required Ubicacion ubicacion,
    required DateTime creadoEn,
    required EstadoReporte estado,
    @Default(<String>[]) List<String> fotos,
  }) = _Reporte;

  /// Sin este constructor privado, freezed NO deja añadir métodos propios.
  const Reporte._();

  /// Validación manual, no la generada por json_serializable: así conservamos
  /// CampoInvalido con el nombre exacto del campo que falló.
  factory Reporte.fromJson(Map<String, dynamic> json) => Reporte(
    id: leerTexto(json, 'id'),
    titulo: leerTexto(json, 'titulo'),
    descripcion: leerTexto(json, 'descripcion'),
    ubicacion: Ubicacion.fromJson(leerMapa(json, 'ubicacion')),
    creadoEn: leerFecha(json, 'creadoEn'),
    estado: EstadoReporte.fromJson(leerMapa(json, 'estado')),
    fotos: json.containsKey('fotos')
        ? (json['fotos'] as List<dynamic>).cast<String>()
        : const <String>[],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'titulo': titulo,
    'descripcion': descripcion,
    'ubicacion': ubicacion.toJson(),
    'creadoEn': creadoEn.toUtc().toIso8601String(),
    'estado': estado.toJson(),
    'fotos': fotos,
  };

  // ── Reglas de negocio: freezed no las toca ──────────────────────────────

  bool get tieneEvidencia => fotos.isNotEmpty;

  bool get sePuedeEditar => estado.sePuedeEditar;

  bool get requiereAtencionPrioritaria =>
      fotos.isNotEmpty &&
      switch (estado) {
        Borrador() || Enviado() || EnRevision() => true,
        Resuelto() || Rechazado() => false,
      };

  bool estaVencido(DateTime ahora) {
    final esTerminal = switch (estado) {
      Resuelto() || Rechazado() => true,
      Borrador() || Enviado() || EnRevision() => false,
    };

    if (esTerminal) return false;

    return ahora.difference(creadoEn) > const Duration(days: 30);
  }

  Duration antiguedad(DateTime ahora) => ahora.difference(creadoEn);
}
