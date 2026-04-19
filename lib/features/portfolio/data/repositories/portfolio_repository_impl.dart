import 'package:dartz/dartz.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../../../../../core/errors/failures.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../../../../core/api/api_consumer.dart';
import '../../../../../core/api/end_points.dart';
import '../models/portfolio_models.dart';

class PortfolioRepositoryImpl implements PortfolioRepository {
  final ApiConsumer apiConsumer;

  PortfolioRepositoryImpl({required this.apiConsumer});

  @override
  Future<Either<Failure, List<ProjectModel>>> getProjects() async {
    try {
      final response = await apiConsumer.get(EndPoints.projects);
      final List<dynamic> data = response;
      return Right(data.map((e) => ProjectModel.fromJson(e)).toList());
    } on ServerException catch (error) {
      return Left(ServerFailure(error.message ?? 'Unknown Error'));
    }
  }

  @override
  Future<Either<Failure, List<SkillModel>>> getSkills() async {
    try {
      final response = await apiConsumer.get(EndPoints.skills);
      final List<dynamic> data = response;
      return Right(data.map((e) => SkillModel.fromJson(e)).toList());
    } on ServerException catch (error) {
      return Left(ServerFailure(error.message ?? 'Unknown Error'));
    }
  }

  @override
  Future<Either<Failure, List<StatModel>>> getStats() async {
    try {
      final response = await apiConsumer.get(EndPoints.stats);
      final List<dynamic> data = response;
      return Right(data.map((e) => StatModel.fromJson(e)).toList());
    } on ServerException catch (error) {
      return Left(ServerFailure(error.message ?? 'Unknown Error'));
    }
  }

  @override
  Future<Either<Failure, List<ExperienceModel>>> getExperience() async {
    try {
      final response = await apiConsumer.get(EndPoints.experience);
      final List<dynamic> data = response;
      return Right(data.map((e) => ExperienceModel.fromJson(e)).toList());
    } on ServerException catch (error) {
      return Left(ServerFailure(error.message ?? 'Unknown Error'));
    }
  }

  @override
  Future<Either<Failure, PersonalInfoModel>> getPersonalInfo() async {
    try {
      final response = await apiConsumer.get(EndPoints.personalInfo);
      return Right(PersonalInfoModel.fromJson(response));
    } on ServerException catch (error) {
      return Left(ServerFailure(error.message ?? 'Unknown Error'));
    }
  }
}
