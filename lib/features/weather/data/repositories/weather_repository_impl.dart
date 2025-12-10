import 'package:dartz/dartz.dart';
import 'package:weather_app/core/errors/exceptions.dart';
import 'package:weather_app/core/errors/failures.dart';
import 'package:weather_app/core/network/network_info.dart';
import 'package:weather_app/features/weather/data/datasources/weather_local_datasource.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_datasource.dart';
import 'package:weather_app/features/weather/data/models/forecast_model.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

abstract class WeatherRepository {
  Future<Either<Failure, WeatherModel>> getCurrentWeather(String cityName);
  Future<Either<Failure, WeatherModel>> getCurrentWeatherByCoordinates(
    double lat,
    double lon,
  );
  Future<Either<Failure, ForecastListModel>> getForecast(String cityName);
  Future<Either<Failure, ForecastListModel>> getForecastByCoordinates(
    double lat,
    double lon,
  );
  Future<Either<Failure, List<Map<String, dynamic>>>> searchCities(
    String query,
  );
}

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final WeatherLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  WeatherRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, WeatherModel>> getCurrentWeather(
    String cityName,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final weather = await remoteDataSource.getCurrentWeather(cityName);
        await localDataSource.cacheWeather(weather);
        return Right(weather);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      try {
        final cachedWeather = await localDataSource.getLastWeather();
        if (cachedWeather != null) {
          return Right(cachedWeather);
        } else {
          return const Left(
            NetworkFailure('No internet connection and no cached data'),
          );
        }
      } on CacheException catch (e) {
        return Left(CacheFailure(e.message));
      }
    }
  }

  @override
  Future<Either<Failure, WeatherModel>> getCurrentWeatherByCoordinates(
    double lat,
    double lon,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final weather = await remoteDataSource.getCurrentWeatherByCoordinates(
          lat,
          lon,
        );
        await localDataSource.cacheWeather(weather);
        return Right(weather);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ForecastListModel>> getForecast(
    String cityName,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final forecast = await remoteDataSource.getForecast(cityName);
        return Right(forecast);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, ForecastListModel>> getForecastByCoordinates(
    double lat,
    double lon,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final forecast = await remoteDataSource.getForecastByCoordinates(
          lat,
          lon,
        );
        return Right(forecast);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> searchCities(
    String query,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final cities = await remoteDataSource.searchCities(query);
        return Right(cities);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on NetworkException catch (e) {
        return Left(NetworkFailure(e.message));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }
}
