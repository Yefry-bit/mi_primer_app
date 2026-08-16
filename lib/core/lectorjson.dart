/// Excepción lanzada cuando un campo del JSON falta o tiene un tipo incorrecto.
class CampoInvalido implements Exception {
  final String campo;
  final String mensaje;

  CampoInvalido(this.campo, this.mensaje);

  @override
  String toString() => 'CampoInvalido en "$campo": $mensaje';
}

/// Lector defensivo de tipos para deserializar archivos JSON.
abstract class LectorJson {
  static String leerTexto(Map<String, dynamic> json, String campo) {
    if (!json.containsKey(campo) || json[campo] == null) {
      throw CampoInvalido(
        campo,
        'El campo es obligatorio y no puede ser nulo.',
      );
    }
    if (json[campo] is! String) {
      throw CampoInvalido(
        campo,
        'Se esperaba un String pero se recibió ${json[campo].runtimeType}.',
      );
    }
    return json[campo] as String;
  }

  static double leerDouble(Map<String, dynamic> json, String campo) {
    if (!json.containsKey(campo) || json[campo] == null) {
      throw CampoInvalido(
        campo,
        'El campo es obligatorio y no puede ser nulo.',
      );
    }
    final valor = json[campo];
    if (valor is num) {
      return valor.toDouble();
    }
    throw CampoInvalido(
      campo,
      'Se esperaba un num pero se recibió ${valor.runtimeType}.',
    );
  }

  static DateTime leerFechaUtc(Map<String, dynamic> json, String campo) {
    final textoFecha = leerTexto(json, campo);
    try {
      final fecha = DateTime.parse(textoFecha);
      if (!fecha.isUtc) {
        throw CampoInvalido(
          campo,
          'La fecha debe estar expresada en formato UTC (terminar en Z).',
        );
      }
      return fecha;
    } on FormatException {
      throw CampoInvalido(
        campo,
        'Formato de fecha ISO-8601 inválido: "$textoFecha".',
      );
    }
  }

  static Map<String, dynamic> leerMapa(
    Map<String, dynamic> json,
    String campo,
  ) {
    if (!json.containsKey(campo) || json[campo] == null) {
      throw CampoInvalido(
        campo,
        'El campo es obligatorio y no puede ser nulo.',
      );
    }
    if (json[campo] is! Map<String, dynamic>) {
      throw CampoInvalido(
        campo,
        'Se esperaba un Map<String, dynamic> pero se recibió ${json[campo].runtimeType}.',
      );
    }
    return json[campo] as Map<String, dynamic>;
  }

  static List<String> leerListaDeTextosOpcional(
    Map<String, dynamic> json,
    String campo,
  ) {
    if (!json.containsKey(campo) || json[campo] == null) {
      return [];
    }
    if (json[campo] is! List) {
      throw CampoInvalido(
        campo,
        'Se esperaba una List pero se recibió ${json[campo].runtimeType}.',
      );
    }
    final listaRaw = json[campo] as List;
    return listaRaw.map((e) {
      if (e is! String) {
        throw CampoInvalido(campo, 'Un elemento de la lista no es un String.');
      }
      return e;
    }).toList();
  }
}
