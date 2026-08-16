import 'package:mi_primer_app/core/json.dart';

/// En qué punto de su vida está un reporte.
///
/// `sealed` garantiza que las únicas subclases posibles son las definidas aquí.
sealed class EstadoReporte {
  const EstadoReporte();

  /// Deserialización centralizada desde JSON.
  factory EstadoReporte.fromJson(Map<String, dynamic> json) {
    final tipo = leerTexto(json, 'tipo');

    return switch (tipo) {
      'borrador' => const Borrador(),
      'enviado' => Enviado(leerFecha(json, 'enviadoEn')),
      'en_revision' => EnRevision(leerTexto(json, 'asignadoA')),
      'resuelto' => Resuelto(
        leerFecha(json, 'resueltoEn'),
        leerTexto(json, 'evidencia'),
      ),
      'rechazado' => Rechazado(leerTexto(json, 'motivo')),
      _ => throw CampoInvalido('estado.tipo', 'no es un estado conocido', tipo),
    };
  }

  /// Serialización simétrica a fromJson.
  Map<String, dynamic> toJson() => switch (this) {
    Borrador() => {'tipo': 'borrador'},
    Enviado(:final enviadoEn) => {
      'tipo': 'enviado',
      'enviadoEn': enviadoEn.toIso8601String(),
    },
    EnRevision(:final asignadoA) => {
      'tipo': 'en_revision',
      'asignadoA': asignadoA,
    },
    Resuelto(:final resueltoEn, :final evidencia) => {
      'tipo': 'resuelto',
      'resueltoEn': resueltoEn.toIso8601String(),
      'evidencia': evidencia,
    },
    Rechazado(:final motivo) => {'tipo': 'rechazado', 'motivo': motivo},
  };

  /// Regla de negocio de edición según estado.
  bool get sePuedeEditar => switch (this) {
    Borrador() || Rechazado() => true,
    Enviado() || EnRevision() || Resuelto() => false,
  };

  /// Etiqueta visible para interfaz de usuario.
  String get etiqueta => switch (this) {
    Borrador() => 'Borrador',
    Enviado() => 'Enviado',
    EnRevision(:final asignadoA) => 'En revisión · $asignadoA',
    Resuelto() => 'Resuelto',
    Rechazado(:final motivo) => 'Rechazado: $motivo',
  };
}

// -----------------------------------------------------------------------------
// Subclases Concretas Inmutables (const)
// -----------------------------------------------------------------------------

final class Borrador extends EstadoReporte {
  const Borrador();

  @override
  bool operator ==(Object other) => other is Borrador;

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Borrador()';
}

final class Enviado extends EstadoReporte {
  final DateTime enviadoEn;

  const Enviado(this.enviadoEn);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Enviado && other.enviadoEn == enviadoEn;

  @override
  int get hashCode => Object.hash(runtimeType, enviadoEn);

  @override
  String toString() => 'Enviado($enviadoEn)';
}

final class EnRevision extends EstadoReporte {
  final String asignadoA;

  const EnRevision(this.asignadoA);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EnRevision && other.asignadoA == asignadoA;

  @override
  int get hashCode => Object.hash(runtimeType, asignadoA);

  @override
  String toString() => 'EnRevision($asignadoA)';
}

final class Resuelto extends EstadoReporte {
  final DateTime resueltoEn;
  final String evidencia;

  const Resuelto(this.resueltoEn, this.evidencia);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Resuelto &&
          other.resueltoEn == resueltoEn &&
          other.evidencia == evidencia;

  @override
  int get hashCode => Object.hash(runtimeType, resueltoEn, evidencia);

  @override
  String toString() => 'Resuelto($resueltoEn, $evidencia)';
}

final class Rechazado extends EstadoReporte {
  final String motivo;

  const Rechazado(this.motivo)
    : assert(motivo.length > 0, 'rechazar exige motivo');

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Rechazado && other.motivo == motivo;

  @override
  int get hashCode => Object.hash(runtimeType, motivo);

  @override
  String toString() => 'Rechazado($motivo)';
}
