import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:consultant_app/injection_container.dart' as di;
import '../../../domain/repositories/experts_repository.dart';
import '../../../domain/entities/expert_profile.dart';
import 'expert_profile_event.dart';
import 'expert_profile_state.dart';

class ExpertProfileBloc extends Bloc<ExpertProfileEvent, ExpertProfileState> {
  ExpertProfileBloc() : super(ExpertProfileInitial()) {
    on<LoadExpertProfile>(_onLoadExpertProfile);
    on<ExpertProfileTabChanged>(_onTabChanged);
    on<FilterExpertProjects>(_onFilterExpertProjects);
  }

  void _onTabChanged(
    ExpertProfileTabChanged event,
    Emitter<ExpertProfileState> emit,
  ) {
    if (state is ExpertProfileLoaded) {
      emit((state as ExpertProfileLoaded).copyWith(selectedIndex: event.index));
    }
  }

  Future<void> _onFilterExpertProjects(
    FilterExpertProjects event,
    Emitter<ExpertProfileState> emit,
  ) async {
    final current = state;
    if (current is! ExpertProfileLoaded) {
      return;
    }

    try {
      final repository = di.sl<ExpertsRepository>();
      final projectsResult = await repository.getExpertProjects(
        current.expert.id,
        categoryId: event.categoryId,
      );

      projectsResult.fold((_) {}, (projects) {
        final updatedExpert = current.expert.copyWith(
          projects: projects,
          projectsCount: projects.length,
        );
        emit(
          ExpertProfileLoaded(
            updatedExpert,
            selectedIndex: current.selectedIndex,
          ),
        );
      });
    } catch (_) {}
  }

  Future<void> _onLoadExpertProfile(
    LoadExpertProfile event,
    Emitter<ExpertProfileState> emit,
  ) async {
    emit(ExpertProfileLoading());
    try {
      final repository = di.sl<ExpertsRepository>();
      if (event.expertId != null) {
        final result = await repository.getExpertProfile(event.expertId!);

        await result.fold<Future<void>>(
          (failure) async {
            emit(ExpertProfileError(failure.message));
          },
          (profile) async {
            final enrichedProfile = await _enrichProfileData(
              repository: repository,
              profile: profile,
              shouldLoadArticles: true,
            );
            emit(ExpertProfileLoaded(enrichedProfile));
          },
        );
        return;
      }

      final result = await repository.getCurrentUserProfile();

      await result.fold<Future<void>>(
        (failure) async {
          emit(ExpertProfileError(failure.message));
        },
        (profile) async {
          final shouldLoadArticles =
              profile.articlesCount > 0 || profile.articleListCount > 0;
          final enrichedProfile = await _enrichProfileData(
            repository: repository,
            profile: profile,
            shouldLoadArticles: shouldLoadArticles,
          );
          emit(ExpertProfileLoaded(enrichedProfile));
        },
      );
    } catch (e) {
      emit(ExpertProfileError('Failed to load profile: $e'));
    }
  }

  Future<ExpertProfile> _enrichProfileData({
    required ExpertsRepository repository,
    required ExpertProfile profile,
    required bool shouldLoadArticles,
  }) async {
    var updatedProfile = profile;

    if (profile.projectsCount > 0) {
      final projectsResult = await repository.getExpertProjects(profile.id);
      updatedProfile = projectsResult.fold(
        (_) => updatedProfile,
        (projects) => updatedProfile.copyWith(
          projects: projects,
          projectsCount: projects.length,
        ),
      );
    }

    if (shouldLoadArticles) {
      final articlesResult = await repository.getExpertArticles(profile.id);
      updatedProfile = articlesResult.fold(
        (_) => updatedProfile,
        (articlesData) => updatedProfile.copyWith(
          articles: articlesData.articles,
          articleListCount: articlesData.count,
        ),
      );
    }

    return updatedProfile;
  }
}
