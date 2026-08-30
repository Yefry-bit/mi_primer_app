import 'package:flutter/material.dart';

import 'package:mi_primer_app/features/reportes/data/reportes_locales.dart';
import 'package:mi_primer_app/features/reportes/domain/reportes.dart';
import 'package:mi_primer_app/features/reportes/presentation/pantalla_reportes_clonada.dart';

/// Pantalla original: lista los reportes leídos desde
/// `assets/data/reportes.json` usando [ReportesLocales].
class PantallaReportes extends StatefulWidget {
  const PantallaReportes({super.key});

  @override
  State<PantallaReportes> createState() => _PantallaReportesState();
}

class _PantallaReportesState extends State<PantallaReportes> {
  // `late final` en el campo: el Future se crea UNA vez.
  // Crearlo dentro de build() lo relanza en cada reconstrucción, y esa es la
  // causa del 90 % de los FutureBuilder que parpadean sin parar.
  late final Future<List<Reporte>> _reportes = ReportesLocales().obtenerTodos();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Reportes'),
      actions: [
        IconButton(
          tooltip: 'Ver pantalla clonada',
          icon: const Icon(Icons.copy_all_outlined),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PantallaReportesClonada()),
          ),
        ),
      ],
    ),

    body: FutureBuilder<List<Reporte>>(
      future: _reportes,

      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          // El mensaje de CampoInvalido dice el campo. Aquí se ve por qué
          // valió la pena escribirlo.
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
  );
}
