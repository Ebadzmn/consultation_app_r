class ExpertArticle {
  final int id;
  final String title;
  final String description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ExpertArticle({
    required this.id,
    required this.title,
    required this.description,
    this.createdAt,
    this.updatedAt,
  });
}

class ExpertArticlesResult {
  final int count;
  final List<ExpertArticle> articles;

  const ExpertArticlesResult({required this.count, required this.articles});
}
