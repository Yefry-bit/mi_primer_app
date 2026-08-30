import 'package:flutter/material.dart';

import 'package:mi_primer_app/features/reportes/data/reportes_locales.dart';
import 'package:mi_primer_app/features/reportes/domain/reportes.dart';

/// Copia de [PantallaReportes]. Mismo comportamiento y misma fuente de datos
/// (`ReportesLocales`); se diferencia solo en apariencia para dejar claro que
/// es la pantalla clonada. Útil como punto de partida si luego quieres que
/// muestre otra fuente de datos o un filtro distinto.
class PantallaReportesClonada extends StatefulWidget {
  const PantallaReportesClonada({super.key});

  @override
  State<PantallaReportesClonada> createState() =>
      _PantallaReportesClonadaState();
}

class _PantallaReportesClonadaState extends State<PantallaReportesClonada> {
  late final Future<List<Reporte>> _reportes = ReportesLocales().obtenerTodos();

  @override
  Widget build(BuildContext context) => Theme(
    // Mismo Material 3, distinto color semilla: así se distingue de un
    // vistazo que estás en la copia y no en la original.
    data: Theme.of(
      context,
    ).copyWith(colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),

    child: Scaffold(
      appBar: AppBar(title: const Text('Reportes (clonada)')),

      body: FutureBuilder<List<Reporte>>(
        future: _reportes,

        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('No se pudo leer:\n${snapshot.error}'));
          }

          final reportes = snapshot.data ?? const <Reporte>[];

          return ListView.separated(
            itemCount: reportes.length,

            separatorBuilder: (_, _) => const Divider(height: 1),

            itemBuilder: (context, i) {
              final reporte = reportes[i];

              return ListTile(
                title: Text(reporte.titulo),

                subtitle: Text(
                  '${reporte.ubicacion.barrio} · ${reporte.estado.etiqueta}',
                ),

                trailing: reporte.tieneEvidencia
                    ? const Icon(Icons.photo_outlined)
                    : null,
              );
            },
          );
        },
      ),
    ),
  );
}
