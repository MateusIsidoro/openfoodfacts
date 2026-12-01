import 'package:flutter_test/flutter_test.dart';
import 'package:atividade5/servicos/validador_nutricional.dart';

void main() {
  group('ValidadorNutricional - Regra de PorÃ§Ã£o e CÃ¡lculo CalÃ³rico', () {
    test('deve aceitar quantidade de porÃ§Ã£o vÃ¡lida', () {
      expect(ValidadorNutricional.validarQuantidadePorcao(100.0), isTrue);
      expect(ValidadorNutricional.validarQuantidadePorcao(250.5), isTrue);
    });

    test('deve lanÃ§ar ArgumentError para quantidade de porÃ§Ã£o zero ou negativa', () {
      expect(
        () => ValidadorNutricional.validarQuantidadePorcao(0.0),
        throwsA(isA<ArgumentError>()),
      );
      expect(
        () => ValidadorNutricional.validarQuantidadePorcao(-50.0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve lanÃ§ar ArgumentError para porÃ§Ã£o superior ao limite de 5000g', () {
      expect(
        () => ValidadorNutricional.validarQuantidadePorcao(5001.0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deve calcular corretamente as calorias da porÃ§Ã£o', () {
      final calorias = ValidadorNutricional.calcularCaloriasPorcao(200.0, 150.0);
      expect(calorias, equals(300.0));
    });

    test('deve recusar cÃ¡lculo se calorias por 100g forem negativas', () {
      expect(
        () => ValidadorNutricional.calcularCaloriasPorcao(-10.0, 100.0),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
