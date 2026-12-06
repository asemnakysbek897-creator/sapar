import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/wiki_response.dart';

part 'wiki_api.g.dart';

/// Retrofit-клиент к API Википедии. Сам HTTP-запрос делает Dio,
/// а код метода генерирует retrofit_generator (файл wiki_api.g.dart).
@RestApi(baseUrl: 'https://ru.wikipedia.org/w/')
abstract class WikiApi {
  factory WikiApi(Dio dio, {String? baseUrl}) = _WikiApi;

  /// GET-запрос: описание и фото сразу для нескольких статей.
  @GET('api.php')
  Future<WikiResponse> getPages(@Queries() Map<String, dynamic> query);
}
