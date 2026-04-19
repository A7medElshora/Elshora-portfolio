import 'package:elshora_portfolio/features/portfolio/data/models/portfolio_models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/portfolio_repository.dart';
import 'portfolio_state.dart';

class PortfolioCubit extends Cubit<PortfolioState> {
  final PortfolioRepository portfolioRepository;

  PortfolioCubit({required this.portfolioRepository})
      : super(PortfolioInitial());

  Future<void> getAllData() async {
    emit(PortfolioLoading());

    // We can fetch all data in parallel
    // We cannot use Future.wait with different types efficiently without losing type info
    // But since we know the order, we can cast.

    final projectsFuture = portfolioRepository.getProjects();
    final skillsFuture = portfolioRepository.getSkills();
    final statsFuture = portfolioRepository.getStats();
    final experienceFuture = portfolioRepository.getExperience();
    final personalInfoFuture = portfolioRepository.getPersonalInfo();

    final results = await Future.wait([
      projectsFuture,
      skillsFuture,
      statsFuture,
      experienceFuture,
      personalInfoFuture,
    ]);

    final projectsResult = results[0];
    final skillsResult = results[1];
    final statsResult = results[2];
    final experienceResult = results[3];
    final personalInfoResult = results[4];

    List<ProjectModel>? projects;
    List<SkillModel>? skills;
    List<StatModel>? stats;
    List<ExperienceModel>? experience;
    PersonalInfoModel? personalInfo;
    String? errorMessage;

    // Handle Projects
    projectsResult.fold(
      (failure) => errorMessage = failure.message,
      (data) => projects = data as List<ProjectModel>,
    );

    // Handle Skills
    skillsResult.fold(
      (failure) => errorMessage = failure.message,
      (data) => skills = data as List<SkillModel>,
    );

    // Handle Stats
    statsResult.fold(
      (failure) => errorMessage = failure.message,
      (data) => stats = data as List<StatModel>,
    );

    // Handle Experience
    experienceResult.fold(
      (failure) => errorMessage = failure.message,
      (data) => experience = data as List<ExperienceModel>,
    );

    // Handle Personal Info
    personalInfoResult.fold(
      (failure) => errorMessage = failure.message,
      (data) => personalInfo = data as PersonalInfoModel,
    );

    if (errorMessage != null &&
        projects == null &&
        skills == null &&
        stats == null &&
        experience == null &&
        personalInfo == null) {
      // If everything failed or we have no data at all
      emit(PortfolioError(errorMessage!));
    } else {
      emit(PortfolioLoaded(
        projects: projects,
        skills: skills,
        stats: stats,
        experience: experience,
        personalInfo: personalInfo,
      ));
    }
  }
}
