import '../../../core/json.dart';
import 'direccion_envio.dart';
import 'estado_pedido.dart';

class Pedido {
  final String id;
  final String cliente;
  final DireccionEnvio direccion;
  final DateTime creadoEn;
  final EstadoPedido estado;
  final List<String> items;
  final double total;

  const Pedido({
    required this.id,
    required this.cliente,
    required this.direccion,
    required this.creadoEn,
    required this.estado,
    this.items = const <String>[],
    required this.total,
  });

  bool get sePuedeCancelar => estado.sePuedeCancelar;

  /// Un pedido con artículos pendientes de entrega necesita seguimiento.
  bool get requiereSeguimiento =>
      items.isNotEmpty &&
      switch (estado) {
        Pendiente() || Confirmado() || Enviado() => true,
        Entregado() || Cancelado() => false,
      };

  Pedido copyWith({
    String? id,
    String? cliente,
    DireccionEnvio? direccion,
    DateTime? creadoEn,
    EstadoPedido? estado,
    List<String>? items,
    double? total,
  }) => Pedido(
    id: id ?? this.id,
    cliente: cliente ?? this.cliente,
    direccion: direccion ?? this.direccion,
    creadoEn: creadoEn ?? this.creadoEn,
    estado: estado ?? this.estado,
    items: items ?? this.items,
    total: total ?? this.total,
  );

  factory Pedido.fromJson(Map<String, dynamic> json) => Pedido(
    id: leerTexto(json, 'id'),
    cliente: leerTexto(json, 'cliente'),
    direccion: DireccionEnvio.fromJson(leerMapa(json, 'direccion')),
    creadoEn: leerFecha(json, 'creadoEn'),
    estado: EstadoPedido.fromJson(leerMapa(json, 'estado')),
    items: json.containsKey('items')
        ? (json['items'] as List<dynamic>).cast<String>()
        : const <String>[],
    total: leerDecimal(json, 'total'),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'cliente': cliente,
    'direccion': direccion.toJson(),
    'creadoEn': creadoEn.toUtc().toIso8601String(),
    'estado': estado.toJson(),
    'items': items,
    'total': total,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Pedido &&
          other.id == id &&
          other.cliente == cliente &&
          other.direccion == direccion &&
          other.creadoEn == creadoEn &&
          other.estado == estado &&
          _listEquals(other.items, items) &&
          other.total == total;

  @override
  int get hashCode => Object.hash(
    id,
    cliente,
    direccion,
    creadoEn,
    estado,
    Object.hashAll(items),
    total,
  );

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  String toString() =>
      'Pedido(id: $id, cliente: $cliente, estado: ${estado.etiqueta})';
}
