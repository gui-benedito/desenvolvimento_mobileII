import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:perfil_usuario/main.dart';

void main() {
  testWidgets('Renderiza tela de perfil', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Perfil de Usuário'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });
}
