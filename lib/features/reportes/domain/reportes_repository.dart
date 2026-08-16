import 'package:mi_primer_app/features/reportes/domain/reportes.dart';

/// Lo que la aplicación necesita saber de los reportes.

///

/// `abstract interface class` = solo contrato: nadie puede heredar de aquí,

/// solo implementarlo. Es la declaración de intenciones más explícita que hay.

abstract interface class ReportesRepository {
  Future<List<Reporte>> obtenerTodos();

  Future<Reporte?> obtenerPorId(String id);
}
