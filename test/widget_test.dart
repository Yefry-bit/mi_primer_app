import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mi_primer_app/main.dart';

void main() {
  testWidgets('PantallaReportes muestra el título "Reportes"', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MiApp());

    // El primer frame muestra el indicador de carga, mientras el Future
    // de ReportesLocales().obtenerTodos() no se resuelve.
    expect(find.text('Reportes'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
