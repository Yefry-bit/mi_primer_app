import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'package:mi_primer_app/core/json.dart';
import 'package:mi_primer_app/features/reportes/domain/reportes.dart';
import 'package:mi_primer_app/features/reportes/domain/reportes_repository.dart';

/// Cómo se lee un archivo de texto. Se inyecta para poder probar sin assets.
typedef LectorDeAssets = Future<String> Function(String ruta);

class ReportesLocales implements ReportesRepository {
  /// El lector entra por el constructor. En producción es `rootBundle`; en las
  /// pruebas, una función que devuelve una cadena. Esa costura de dos líneas
  /// es lo que hace que las pruebas no necesiten ni Flutter ni el bundle.
  ReportesLocales({
    LectorDeAssets? lector,
    this.ruta = 'assets/data/reportes.json',
  }) : _lector = lector ?? rootBundle.loadString;

  final LectorDeAssets _lector;
  final String ruta;

  /// El archivo no cambia mientras la app corre: leerlo y parsearlo en cada
  /// pantalla sería tirar trabajo a la basura.
  List<Reporte>? _cache;

  @override
  Future<List<Reporte>> obtenerTodos() async {
    final guardado = _cache;
    if (guardado != null) return guardado;

    final crudo = await _lector(ruta);
    final decodificado = jsonDecode(crudo);

    if (decodificado is! List) {
      throw CampoInvalido('(raíz)', 'el archivo debe contener una lista', null);
    }

    return _cache = decodificado
        .map((e) => Reporte.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }

  @override
  Future<Reporte?> obtenerPorId(String id) async {
    // firstWhere sin orElse lanza `Bad state: No element` cuando no encuentra.
    // Un bucle explícito devuelve null y se lee mejor que el orElse con truco.
    for (final reporte in await obtenerTodos()) {
      if (reporte.id == id) return reporte;
    }
    return null;
  }
}
