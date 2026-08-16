import '../../../core/json.dart';

sealed class EstadoPedido {
  const EstadoPedido();

  factory EstadoPedido.fromJson(Map<String, dynamic> json) {
    final tipo = leerTexto(json, 'tipo');

    return switch (tipo) {
      'pendiente' => const Pendiente(),
      'confirmado' => Confirmado(leerFecha(json, 'confirmadoEn')),
      'enviado' => Enviado(
        leerFecha(json, 'enviadoEn'),
        leerTexto(json, 'guiaRastreo'),
      ),
      'entregado' => Entregado(leerFecha(json, 'entregadoEn')),
      'cancelado' => Cancelado(leerTexto(json, 'motivo')),
      _ => throw CampoInvalido('estado.tipo', 'no es un estado conocido', tipo),
    };
  }

  Map<String, dynamic> toJson() => switch (this) {
    Pendiente() => {'tipo': 'pendiente'},
    Confirmado(:final confirmadoEn) => {
      'tipo': 'confirmado',
      'confirmadoEn': confirmadoEn.toIso8601String(),
    },
    Enviado(:final enviadoEn, :final guiaRastreo) => {
      'tipo': 'enviado',
      'enviadoEn': enviadoEn.toIso8601String(),
      'guiaRastreo': guiaRastreo,
    },
    Entregado(:final entregadoEn) => {
      'tipo': 'entregado',
      'entregadoEn': entregadoEn.toIso8601String(),
    },
    Cancelado(:final motivo) => {'tipo': 'cancelado', 'motivo': motivo},
  };

  bool get sePuedeCancelar => switch (this) {
    Pendiente() || Confirmado() => true,
    Enviado() || Entregado() || Cancelado() => false,
  };

  String get etiqueta => switch (this) {
    Pendiente() => 'Pendiente',
    Confirmado() => 'Confirmado',
    Enviado(:final guiaRastreo) => 'Enviado · guía $guiaRastreo',
    Entregado() => 'Entregado',
    Cancelado(:final motivo) => 'Cancelado: $motivo',
  };
}

final class Pendiente extends EstadoPedido {
  const Pendiente();

  @override
  bool operator ==(Object other) => other is Pendiente;

  @override
  int get hashCode => runtimeType.hashCode;
}

final class Confirmado extends EstadoPedido {
  final DateTime confirmadoEn;
  const Confirmado(this.confirmadoEn);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Confirmado && other.confirmadoEn == confirmadoEn;

  @override
  int get hashCode => Object.hash(runtimeType, confirmadoEn);
}

final class Enviado extends EstadoPedido {
  final DateTime enviadoEn;
  final String guiaRastreo;
  const Enviado(this.enviadoEn, this.guiaRastreo);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Enviado &&
          other.enviadoEn == enviadoEn &&
          other.guiaRastreo == guiaRastreo;

  @override
  int get hashCode => Object.hash(runtimeType, enviadoEn, guiaRastreo);
}

final class Entregado extends EstadoPedido {
  final DateTime entregadoEn;
  const Entregado(this.entregadoEn);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Entregado && other.entregadoEn == entregadoEn;

  @override
  int get hashCode => Object.hash(runtimeType, entregadoEn);
}

final class Cancelado extends EstadoPedido {
  final String motivo;
  const Cancelado(this.motivo)
    : assert(motivo.length > 0, 'cancelar exige motivo');

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Cancelado && other.motivo == motivo;

  @override
  int get hashCode => Object.hash(runtimeType, motivo);
}
