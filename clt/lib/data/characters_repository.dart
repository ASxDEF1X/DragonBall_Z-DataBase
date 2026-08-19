import 'package:dio/dio.dart';

import 'character.dart';

abstract interface class CharactersRepository {
  Future<List<Character>> getCharacters();
}

class DioCharactersRepository implements CharactersRepository {
  DioCharactersRepository({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://dragonball-api.com/api',
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
              headers: const {'Accept': 'application/json'},
            ),
          );

  final Dio _dio;

  @override
  Future<List<Character>> getCharacters() async {
    try {
      final response = await _dio.get<Object?>(
        '/characters',
        queryParameters: const {'page': 1, 'limit': 58},
      );

      final data = response.data;
      final Object? rawItems;
      if (data is Map<String, dynamic>) {
        rawItems = data['items'];
      } else {
        rawItems = data;
      }

      if (rawItems is! List) {
        throw const CharactersException(
          'Сервер вернул данные в неожиданном формате.',
        );
      }

      return rawItems
          .whereType<Map>()
          .map((item) => Character.fromJson(Map<String, dynamic>.from(item)))
          .toList(growable: false);
    } on DioException catch (error) {
      throw CharactersException(_messageFor(error));
    }
  }

  String _messageFor(DioException error) {
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        'Сервер отвечает слишком долго. Попробуйте ещё раз.',
      DioExceptionType.connectionError =>
        'Нет соединения с интернетом. Проверьте сеть.',
      DioExceptionType.badResponse =>
        'Ошибка сервера: ${error.response?.statusCode ?? 'неизвестный код'}.',
      _ => 'Не удалось загрузить персонажей.',
    };
  }
}

class CharactersException implements Exception {
  const CharactersException(this.message);

  final String message;

  @override
  String toString() => message;
}
