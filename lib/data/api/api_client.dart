import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: "https://newsapi.org/v2")
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @GET("/everything")
  Future<HttpResponse<dynamic>> getArticles({
    @Query("q") required String query,
    @Query("apiKey") required String apiKey,
  });
  @GET("/everything")
  Future<HttpResponse<dynamic>> getSources({
    @Query("q") required String query,
    @Query("apiKey") required String apiKey,
  });
}
