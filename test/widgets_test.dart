import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_ui/commons/widgets/badges/badge_status.dart';
import 'package:flutter_widgets_ui/commons/widgets/buttons/button_secondary.dart';
import 'package:flutter_widgets_ui/commons/widgets/cards/card_generico.dart';

void main() {
  testWidgets('renderiza ButtonSecondary e chama callback', (tester) async {
    var pressed = false;
    await tester.pumpWidget(MaterialApp(
      home: ButtonSecondary(textoBotao: 'Continuar', funcaoBotao: () => pressed = true),
    ));

    expect(find.text('Continuar'), findsOneWidget);
    await tester.tap(find.text('Continuar'));
    expect(pressed, isTrue);
  });

  testWidgets('renderiza CardGenerico com seu conteúdo', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CardGenerico(child: Text('Conteúdo'))));

    expect(find.byType(CardGenerico), findsOneWidget);
    expect(find.text('Conteúdo'), findsOneWidget);
  });

  testWidgets('renderiza BadgeStatus com o status informado', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: BadgeStatus(status: 'Ativo')));

    expect(find.text('Ativo'), findsOneWidget);
    expect(find.byType(BadgeStatus), findsOneWidget);
  });
}
