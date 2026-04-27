// test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sorteador_da_sorte/main.dart';

void main() {
  testWidgets('Sorteador da Sorte - Teste de funcionalidade', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SorteadorApp());

    // Verifica se o título da AppBar está correto
    expect(find.text('Sorteador SENAI'), findsOneWidget);
    
    // Verifica se o botão "Tentar a Sorte" existe
    expect(find.text('Tentar a Sorte'), findsOneWidget);
    
    // Verifica se inicialmente mostra '?' (número não sorteado ainda)
    expect(find.text('?'), findsOneWidget);
    
    // Tapa no botão "Tentar a Sorte"
    await tester.tap(find.text('Tentar a Sorte'));
    await tester.pump(); // Aguarda a reconstrução da interface
    
    // Verifica se o '?' foi substituído por um número (1-100)
    // O texto agora deve ser um número entre 1 e 100
    final numeroSorteado = tester.widget<Text>(find.byType(Text).first);
    final textoNumero = numeroSorteado.data;
    
    expect(textoNumero, isNot('?'), reason: 'O número deve ser diferente de ?');
    expect(textoNumero, isNot(equals('0')), reason: 'O número deve ser entre 1 e 100');
    
    // Verifica se o texto informativo aparece após o sorteio
    expect(find.textContaining('Seu número da sorte é'), findsOneWidget);
    
    // Testa múltiplos sorteios
    for (int i = 0; i < 5; i++) {
      await tester.tap(find.text('Tentar a Sorte'));
      await tester.pump();
      
      final novoNumero = tester.widget<Text>(find.byType(Text).first);
      final novoTexto = novoNumero.data;
      
      // Verifica se é um número (não contém letras)
      expect(int.tryParse(novoTexto ?? ''), isNotNull, reason: 'Deve mostrar um número');
    }
  });
  
  testWidgets('Teste de layout - Column centralizada', (WidgetTester tester) async {
    await tester.pumpWidget(const SorteadorApp());
    
    // Verifica se existe uma Column como widget central
    final centerWidget = tester.widget<Center>(find.byType(Center));
    expect(centerWidget, isNotNull, reason: 'Deve ter um Center');
    
    // Verifica se existe Column dentro do Center
    expect(find.byType(Column), findsOneWidget, reason: 'Deve ter uma Column');
    
    // Verifica se existe SizedBox para espaçamento
    expect(find.byType(SizedBox), findsWidgets, reason: 'Deve ter espaçamento');
  });
  
  testWidgets('Teste de geração de números aleatórios', (WidgetTester tester) async {
    await tester.pumpWidget(const SorteadorApp());
    
    // Coleta 10 números sorteados
    Set<int> numerosSorteados = {};
    
    for (int i = 0; i < 10; i++) {
      await tester.tap(find.text('Tentar a Sorte'));
      await tester.pump();
      
      final textoNumero = tester.widget<Text>(find.byType(Text).first).data;
      final numero = int.tryParse(textoNumero ?? '');
      
      if (numero != null) {
        numerosSorteados.add(numero);
      }
    }
    
    // Verifica se todos os números estão entre 1 e 100
    for (var numero in numerosSorteados) {
      expect(numero, greaterThanOrEqualTo(1), reason: 'Número deve ser >= 1');
      expect(numero, lessThanOrEqualTo(100), reason: 'Número deve ser <= 100');
    }
    
    // Opcional: Verifica se houve variação (não é sempre o mesmo número)
    print('Números sorteados: $numerosSorteados');
  });
}