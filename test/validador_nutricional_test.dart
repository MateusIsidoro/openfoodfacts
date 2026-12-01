import 'package:flutter_test/flutter_test.dart';
import 'package:atividade5/servicos/validador_nutricional.dart';

void main() {
  group('ValidadorNutricional - Regra de Porção e Cálculo Calórico', () {
    test('deve aceitar quantidade de porção válida', () {
      expect(ValidadorNutricional.validarQuantidadePorcao(100.0), isTrue);
      expect(ValidadorNutricional.validarQuantidadePorcao(250.5), isTrue);
    });

    test('deve lançar ArgumentError para quantidade de porção zero ou negativa', () {
      expect(
        () => ValidadorNutricional.validarQuantidadePorcao(0.0),
        throwsA(isA<ArgumentError>()),
      );
      expect(
        () => ValidadorNutricional.validarQuantidadePorcao(-50.0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lançar ArgumentError para porção superior ao limite de 5000g', () {
      expect(
        () => ValidadorNutricional.validarQuantidadePorcao(5001.0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve calcular corretamente as calorias da porção', () {
      final calorias = ValidadorNutricional.calcularCaloriasPorcao(200.0, 150.0);
      expect(calorias, equals(300.0));
    });

    test('deve recusar cálculo se calorias por 100g forem negativas', () {
      expect(
        () => ValidadorNutricional.calcularCaloriasPorcao(-10.0, 100.0),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
