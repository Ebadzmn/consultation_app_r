import 'project.dart';
import 'expert_article.dart';

class ExpertEducation {
  final int? id;
  final String educationType;
  final bool specializedEducation;
  final String educationalInstitution;
  final int? diplomaNumber;

  const ExpertEducation({
    this.id,
    required this.educationType,
    required this.specializedEducation,
    required this.educationalInstitution,
    this.diplomaNumber,
  });

  ExpertEducation copyWith({
    int? id,
    String? educationType,
    bool? specializedEducation,
    String? educationalInstitution,
    int? diplomaNumber,
  }) {
    return ExpertEducation(
      id: id ?? this.id,
      educationType: educationType ?? this.educationType,
      specializedEducation: specializedEducation ?? this.specializedEducation,
      educationalInstitution:
          educationalInstitution ?? this.educationalInstitution,
      diplomaNumber: diplomaNumber ?? this.diplomaNumber,
    );
  }
}

class ExpertProfile {
  final String id;
  final String name;
  final double rating;
  final String imageUrl;
  final List<String> areas;
  final List<int> categoryIds;
  final int articlesCount;
  final int pollsCount;
  final int reviewsCount;
  final int answersCount;
  final String education;
  final List<ExpertEducation> educationItems;
  final String experience;
  final String? linkedinUrl;
  final String? hhUrl;
  final int? age;
  final String description;
  final String cost;
  final int researchCount;
  final int
  articleListCount; // "Articles 10" in stats vs list count? Design shows "Researches 30", "Articles 10", "Questions 12" tab like headers
  final int questionsCount;
  final int projectsCount;
  final List<Project> projects;
  final List<ExpertArticle> articles;

  const ExpertProfile({
    required this.id,
    required this.name,
    required this.rating,
    required this.imageUrl,
    required this.areas,
    this.categoryIds = const [],
    required this.articlesCount,
    required this.pollsCount,
    required this.reviewsCount,
    required this.answersCount,
    required this.education,
    this.educationItems = const [],
    required this.experience,
    this.linkedinUrl,
    this.hhUrl,
    this.age,
    required this.description,
    required this.cost,
    required this.researchCount,
    required this.articleListCount,
    required this.questionsCount,
    required this.projectsCount,
    this.projects = const [],
    this.articles = const [],
  });

  ExpertProfile copyWith({
    String? id,
    String? name,
    double? rating,
    String? imageUrl,
    List<String>? areas,
    List<int>? categoryIds,
    int? articlesCount,
    int? pollsCount,
    int? reviewsCount,
    int? answersCount,
    String? education,
    List<ExpertEducation>? educationItems,
    String? experience,
    String? linkedinUrl,
    String? hhUrl,
    int? age,
    String? description,
    String? cost,
    int? researchCount,
    int? articleListCount,
    int? questionsCount,
    int? projectsCount,
    List<Project>? projects,
    List<ExpertArticle>? articles,
  }) {
    return ExpertProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      rating: rating ?? this.rating,
      imageUrl: imageUrl ?? this.imageUrl,
      areas: areas ?? this.areas,
      categoryIds: categoryIds ?? this.categoryIds,
      articlesCount: articlesCount ?? this.articlesCount,
      pollsCount: pollsCount ?? this.pollsCount,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      answersCount: answersCount ?? this.answersCount,
      education: education ?? this.education,
      educationItems: educationItems ?? this.educationItems,
      experience: experience ?? this.experience,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      hhUrl: hhUrl ?? this.hhUrl,
      age: age ?? this.age,
      description: description ?? this.description,
      cost: cost ?? this.cost,
      researchCount: researchCount ?? this.researchCount,
      articleListCount: articleListCount ?? this.articleListCount,
      questionsCount: questionsCount ?? this.questionsCount,
      projectsCount: projectsCount ?? this.projectsCount,
      projects: projects ?? this.projects,
      articles: articles ?? this.articles,
    );
  }
}
