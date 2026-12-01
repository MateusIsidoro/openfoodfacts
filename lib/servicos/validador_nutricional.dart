/// Validador de regras de domÃ­nio nutricional do aplicativo NutriBusca.
class ValidadorNutricional {
  static const double limiteMaximoPorcaoGramas = 5000.0;

  /// Valida se a quantidade de porÃ§Ã£o informada Ã© positiva e viÃ¡vel.
  /// LanÃ§a [ArgumentError] caso o valor seja menor ou igual a zero ou exceda o limite.
  static bool validarQuantidadePorcao(double gramas) {
    if (gramas <= 0) {
      throw ArgumentError(
        'A quantidade da porÃ§Ã£o deve ser estritamente positiva.',
      );
    }
    if (gramas > limiteMaximoPorcaoGramas) {
      throw ArgumentError(
        'A quantidade da porÃ§Ã£o nÃ£o pode exceder ${limiteMaximoPorcaoGramas.toInt()}g.',
      );
    }
    return true;
  }

  /// Calcula a quantidade calÃ³rica proporcional Ã  porÃ§Ã£o consumida.
  /// [caloriasPor100g]: densidade energÃ©tica informada na tabela nutricional.
  /// [porcaoGramas]: quantidade consumida pelo usuÃ¡rio.
  static double calcularCaloriasPorcao(
    double caloriasPor100g,
    double porcaoGramas,
  ) {
    validarQuantidadePorcao(porcaoGramas);
    if (caloriasPor100g < 0) {
      throw ArgumentError('As calorias por 100g nÃ£o podem ser negativas.');
    }
    return (caloriasPor100g * porcaoGramas) / 100.0;
  }
}
