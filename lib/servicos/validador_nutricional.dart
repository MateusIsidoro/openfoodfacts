/// Validador de regras de domínio nutricional do aplicativo NutriBusca.
class ValidadorNutricional {
  static const double limiteMaximoPorcaoGramas = 5000.0;

  /// Valida se a quantidade de porção informada é positiva e viável.
  /// Lança [ArgumentError] caso o valor seja menor ou igual a zero ou exceda o limite.
  static bool validarQuantidadePorcao(double gramas) {
    if (gramas <= 0) {
      throw ArgumentError(
        'A quantidade da porção deve ser estritamente positiva.',
      );
    }
    if (gramas > limiteMaximoPorcaoGramas) {
      throw ArgumentError(
        'A quantidade da porção não pode exceder ${limiteMaximoPorcaoGramas.toInt()}g.',
      );
    }
    return true;
  }

  /// Calcula a quantidade calórica proporcional à porção consumida.
  /// [caloriasPor100g]: densidade energética informada na tabela nutricional.
  /// [porcaoGramas]: quantidade consumida pelo usuário.
  static double calcularCaloriasPorcao(
    double caloriasPor100g,
    double porcaoGramas,
  ) {
    validarQuantidadePorcao(porcaoGramas);
    if (caloriasPor100g < 0) {
      throw ArgumentError('As calorias por 100g não podem ser negativas.');
    }
    return (caloriasPor100g * porcaoGramas) / 100.0;
  }
}
