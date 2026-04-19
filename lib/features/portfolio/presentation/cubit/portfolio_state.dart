import 'package:equatable/equatable.dart';
import '../../data/models/portfolio_models.dart';

abstract class PortfolioState extends Equatable {
  const PortfolioState();

  @override
  List<Object> get props => [];
}

class PortfolioInitial extends PortfolioState {}

class PortfolioLoading extends PortfolioState {}

class PortfolioLoaded extends PortfolioState {
  final List<ProjectModel>? projects;
  final List<SkillModel>? skills;
  final List<StatModel>? stats;
  final List<ExperienceModel>? experience;
  final PersonalInfoModel? personalInfo;

  const PortfolioLoaded({
    this.projects,
    this.skills,
    this.stats,
    this.experience,
    this.personalInfo,
  });

  PortfolioLoaded copyWith({
    List<ProjectModel>? projects,
    List<SkillModel>? skills,
    List<StatModel>? stats,
    List<ExperienceModel>? experience,
    PersonalInfoModel? personalInfo,
  }) {
    return PortfolioLoaded(
      projects: projects ?? this.projects,
      skills: skills ?? this.skills,
      stats: stats ?? this.stats,
      experience: experience ?? this.experience,
      personalInfo: personalInfo ?? this.personalInfo,
    );
  }

  @override
  List<Object> get props => [
        projects ?? [],
        skills ?? [],
        stats ?? [],
        experience ?? [],
        personalInfo ?? ''
      ];
}

class PortfolioError extends PortfolioState {
  final String message;
  const PortfolioError(this.message);

  @override
  List<Object> get props => [message];
}
