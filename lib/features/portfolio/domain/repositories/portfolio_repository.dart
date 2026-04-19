import 'package:dartz/dartz.dart';
import '../../data/models/portfolio_models.dart';
import '../../../../../core/errors/failures.dart';

abstract class PortfolioRepository {
  Future<Either<Failure, List<ProjectModel>>> getProjects();
  Future<Either<Failure, List<SkillModel>>> getSkills();
  Future<Either<Failure, List<StatModel>>> getStats();
  Future<Either<Failure, List<ExperienceModel>>> getExperience();
  Future<Either<Failure, PersonalInfoModel>> getPersonalInfo();
}
