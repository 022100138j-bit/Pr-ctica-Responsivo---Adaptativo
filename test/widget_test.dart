// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_primer_app/main.dart';

void main() {
  testWidgets('Dashboard carga correctamente', (WidgetTester tester) async {
    // Construir nuestra app
    await tester.pumpWidget(const AdaptableDashboardApp());

    // Verificar que el texto del balance aparece
    expect(find.text('Balance Total'), findsOneWidget);
    expect(find.text('\$12,456.89'), findsOneWidget);
    
    // Verificar que las acciones rápidas están presentes
    expect(find.text('Enviar'), findsOneWidget);
    expect(find.text('Recibir'), findsOneWidget);
    expect(find.text('Pagar'), findsOneWidget);
    expect(find.text('Más'), findsOneWidget);
    
    // Verificar que hay transacciones
    expect(find.text('Últimas Transacciones'), findsOneWidget);
  });
}