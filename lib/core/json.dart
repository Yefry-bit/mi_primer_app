/// Excepción para representar un campo inválido al parsear JSON.
class CampoInvalido implements Exception {
  final String campo;
  final String mensaje;
  final dynamic valor;

  CampoInvalido(this.campo, this.mensaje, this.valor);

  @override
  String toString() =>
      'CampoInvalido: el campo "$campo" $mensaje (valor recibido: $valor)';
}

/// Lee un campo String obligatorio y no vacío.
String leerTexto(Map<String, dynamic> json, String clave) {
  final valor = json[clave];

  if (valor == null || valor is! String) {
    throw CampoInvalido(clave, 'se esperaba un String', valor);
  }

  if (valor.isEmpty) {
    throw CampoInvalido(clave, 'no puede estar vacío', valor);
  }

  return valor;
}

/// Lee un campo DateTime obligatorio en formato ISO 8601.
DateTime leerFecha(Map<String, dynamic> json, String clave) {
  final valor = json[clave];

  if (valor == null || valor is! String) {
    throw CampoInvalido(
      clave,
      'se esperaba una fecha en formato ISO 8601 String',
      valor,
    );
  }

  final fecha = DateTime.tryParse(valor);
  if (fecha == null) {
    throw CampoInvalido(
      clave,
      'la fecha no tiene un formato ISO 8601 válido',
      valor,
    );
  }

  return fecha.toUtc();
}

/// Lee un campo Map<String, dynamic> obligatorio (para objetos anidados).
Map<String, dynamic> leerMapa(Map<String, dynamic> json, String clave) {
  final valor = json[clave];

  if (valor == null || valor is! Map<String, dynamic>) {
    throw CampoInvalido(clave, 'se esperaba un objeto JSON (Map)', valor);
  }

  return valor;
}

/// Lee un campo numérico obligatorio (acepta int o double en el JSON) y lo
/// devuelve como double.
double leerDecimal(Map<String, dynamic> json, String clave) {
  final valor = json[clave];

  if (valor == null || valor is! num) {
    throw CampoInvalido(clave, 'se esperaba un número', valor);
  }

  return valor.toDouble();
}
