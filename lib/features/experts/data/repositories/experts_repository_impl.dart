import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/expert_entity.dart';
import '../../domain/entities/expert_profile.dart';
import '../../domain/entities/expert_article.dart';
import '../../domain/entities/project.dart';
import '../../domain/repositories/experts_repository.dart';
import '../data_sources/experts_remote_data_source.dart';
import '../../domain/entities/available_work_dates_entity.dart';
import '../../domain/entities/expert_consultations_overview.dart';
import '../../presentation/models/consultation_appointment.dart';

class ExpertsRepositoryImpl implements ExpertsRepository {
  final ExpertsRemoteDataSource remoteDataSource;

  ExpertsRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, List<ExpertEntity>>> getExperts({
    int page = 1,
    int pageSize = 10,
    double? minRating,
    List<int>? categoryIds,
    String? sortBy,
    String? search,
  }) async {
    try {
      final experts = await remoteDataSource.getExperts(
        page: page,
        pageSize: pageSize,
        minRating: minRating,
        categoryIds: categoryIds,
        sortBy: sortBy,
        search: search,
      );
      return Right(experts);
    } catch (e) {
      return const Left(ServerFailure('Failed to load experts'));
    }
  }

  @override
  Future<Either<Failure, ExpertProfile>> getExpertProfile(
    String expertId,
  ) async {
    try {
      final profile = await remoteDataSource.getExpertProfile(expertId);
      return Right(profile);
    } catch (e) {
      return const Left(ServerFailure('Failed to load expert profile'));
    }
  }

  @override
  Future<Either<Failure, ExpertArticlesResult>> getExpertArticles(
    String expertId,
  ) async {
    try {
      final articles = await remoteDataSource.getExpertArticles(expertId);
      return Right(articles);
    } catch (e) {
      return const Left(ServerFailure('Failed to load expert articles'));
    }
  }

  @override
  Future<Either<Failure, ExpertProfile>> getCurrentUserProfile() async {
    try {
      final profile = await remoteDataSource.getCurrentUserProfile();
      return Right(profile);
    } catch (e) {
      return const Left(ServerFailure('Failed to load current profile'));
    }
  }

  @override
  Future<Either<Failure, List<Project>>> getExpertProjects(
    String expertId, {
    int? categoryId,
  }) async {
    try {
      final projects = await remoteDataSource.getExpertProjects(
        expertId,
        categoryId: categoryId,
      );
      return Right(projects);
    } catch (e) {
      return const Left(ServerFailure('Failed to load expert projects'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getProjectDetails(
    String projectId,
  ) async {
    try {
      final data = await remoteDataSource.getProjectDetails(projectId);
      return Right(data);
    } catch (e) {
      return const Left(ServerFailure('Failed to load project details'));
    }
  }

  @override
  Future<Either<Failure, AvailableWorkDatesEntity>> getAvailableWorkDates(
    String expertId,
  ) async {
    try {
      final result = await remoteDataSource.getAvailableWorkDates(expertId);
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to load available dates'));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getAvailableTimeSlots({
    required String expertId,
    required DateTime selectedDate,
  }) async {
    try {
      final result = await remoteDataSource.getAvailableTimeSlots(
        expertId,
        selectedDate,
      );
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to load available timeslots'));
    }
  }

  @override
  Future<Either<Failure, void>> createAppointment({
    required String expertId,
    required DateTime appointmentDate,
    required String appointmentTime,
    required int categoryId,
    required String notes,
  }) async {
    try {
      await remoteDataSource.createAppointment(
        expertId: expertId,
        appointmentDate: appointmentDate,
        appointmentTime: appointmentTime,
        categoryId: categoryId,
        notes: notes,
      );
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to create appointment'));
    }
  }

  @override
  Future<Either<Failure, List<ConsultationAppointment>>> getClientAppointments({
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      final result = await remoteDataSource.getClientAppointments(
        start: start,
        end: end,
      );
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to load client appointments'));
    }
  }

  @override
  Future<Either<Failure, ExpertConsultationsOverview>> getExpertAppointments({
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      final result = await remoteDataSource.getExpertAppointments(
        start: start,
        end: end,
      );
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to load expert appointments'));
    }
  }

  @override
  Future<Either<Failure, void>> updateSchedule({
    required List<Map<String, dynamic>> schedule,
  }) async {
    try {
      await remoteDataSource.updateSchedule(schedule: schedule);
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to update schedule'));
    }
  }

  @override
  Future<Either<Failure, String?>> getScheduleTimezone() async {
    try {
      final result = await remoteDataSource.getScheduleTimezone();
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to load schedule timezone'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getSchedule() async {
    try {
      final result = await remoteDataSource.getSchedule();
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to load schedule'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getScheduleExtraList({
    required String view,
    required DateTime periodStart,
  }) async {
    try {
      final result = await remoteDataSource.getScheduleExtraList(
        view: view,
        periodStart: periodStart,
      );
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to load extra schedule list'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> createScheduleExtra({
    required Map<String, dynamic> payload,
  }) async {
    try {
      final result = await remoteDataSource.createScheduleExtra(
        payload: payload,
      );
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure('Failed to create extra schedule'));
    }
  }

  @override
  Future<Either<Failure, void>> createProject({
    required String name,
    required int year,
    required List<int> categoryIds,
    required List<int> memberIds,
    required List<String> keyResults,
    required String goals,
    required int? customerId,
    required String company,
  }) async {
    try {
      await remoteDataSource.createProject(
        name: name,
        year: year,
        categoryIds: categoryIds,
        memberIds: memberIds,
        keyResults: keyResults,
        goals: goals,
        customerId: customerId,
        company: company,
      );
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to create project'));
    }
  }
}
