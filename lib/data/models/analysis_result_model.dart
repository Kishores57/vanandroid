class AnalysisResultModel {
  final String speciesPrediction;
  final double confidenceScore;
  final int estimatedAge;
  final double ecologicalImportanceScore;

  AnalysisResultModel({
    required this.speciesPrediction,
    required this.confidenceScore,
    required this.estimatedAge,
    required this.ecologicalImportanceScore,
  });
}
