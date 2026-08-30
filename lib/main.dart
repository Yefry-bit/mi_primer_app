import 'package:flutter/material.dart';

import 'package:mi_primer_app/features/reportes/presentation/pantalla_reportes.dart';

void main() => runApp(const MiApp());

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Reportes',

    theme: ThemeData(colorSchemeSeed: Colors.indigo),

    home: const PantallaReportes(),
  );
}
