class DiagnosticResult {
  final String moduleName;
  final double scorePercentage;
  final String
  category; // "Área crítica", "En desarrollo", "Favorable", "Fortaleza"
  final String interpretation;
  final String recommendation;
  final String theoryBasis;

  DiagnosticResult({
    required this.moduleName,
    required this.scorePercentage,
    required this.category,
    required this.interpretation,
    required this.recommendation,
    required this.theoryBasis,
  });
}
