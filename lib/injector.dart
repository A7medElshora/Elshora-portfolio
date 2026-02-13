import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'core/api/api_consumer.dart';
import 'core/api/dio_consumer.dart';
import 'features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'features/portfolio/domain/repositories/portfolio_repository.dart';
import 'features/portfolio/presentation/cubit/portfolio_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Portfolio
  // Bloc
  sl.registerFactory(() => PortfolioCubit(portfolioRepository: sl()));

  // Repository
  sl.registerLazySingleton<PortfolioRepository>(
      () => PortfolioRepositoryImpl(apiConsumer: sl()));

  //! Core
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(client: sl()));

  //! External
  sl.registerLazySingleton(() => Dio());
}
