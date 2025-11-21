import 'package:dio/dio.dart';
import 'package:newsapp/models/articels_response.dart';
import 'package:newsapp/models/sources_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retrofit/retrofit.dart';
part 'api_client.g.dart';
//dart run build_runner build
//dart run build_runner build watch


@RestApi(baseUrl: 'https://newsapi.org')

abstract class ApiClient {
  factory ApiClient(Dio dio) = _ApiClient;
  @GET('https://newsapi.org/v2/top-headlines/sources')
  Future <SourcesResponse> getSources(@Query('category') String category);
  @GET('https://newsapi.org/v2/everything')
  Future <ArticelsResponse> getArticels(@Query('sources') String sources);
}
Dio buildDioObj(){
  Dio dio=Dio();
  dio.options=BaseOptions(
      baseUrl:"https://newsapi.org",
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
      headers: {
        "Authorization":"106c5c06107e40979afb0c0fc939b4d2"

      }
  );
  dio.interceptors.add((PrettyDioLogger(
    responseHeader: true,
    responseBody: true,
    requestBody: true,
    requestHeader: true,
  )));
  return dio;

}
