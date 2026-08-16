import '../../../core/json.dart';

class DireccionEnvio {
  final String calle;
  final String ciudad;
  final String codigoPostal;

  const DireccionEnvio({
    required this.calle,
    required this.ciudad,
    required this.codigoPostal,
  });

  factory DireccionEnvio.fromJson(Map<String, dynamic> json) => DireccionEnvio(
    calle: leerTexto(json, 'calle'),
    ciudad: leerTexto(json, 'ciudad'),
    codigoPostal: leerTexto(json, 'codigoPostal'),
  );

  Map<String, dynamic> toJson() => {
    'calle': calle,
    'ciudad': ciudad,
    'codigoPostal': codigoPostal,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DireccionEnvio &&
          other.calle == calle &&
          other.ciudad == ciudad &&
          other.codigoPostal == codigoPostal;

  @override
  int get hashCode => Object.hash(calle, ciudad, codigoPostal);

  @override
  String toString() => 'DireccionEnvio($calle, $ciudad, $codigoPostal)';
}
