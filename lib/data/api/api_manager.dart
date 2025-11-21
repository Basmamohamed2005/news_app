import 'package:dio/dio.dart';
import 'package:newsapp/models/sources_response.dart';
import 'package:newsapp/models/articels_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
@deprecated
class ApiManager {
  late Dio dio =buildDioObj();

  Dio buildDioObj(){
    Dio dio=Dio();
    dio.options=BaseOptions(
        baseUrl:"https://newsapi.org",
      connectTimeout: Duration(seconds: 30),
        receiveTimeout: Duration(seconds: 30),
      headers: {
        "Authorization":apikey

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
  final String baseUrl="newsapi.org";
  final String apikey="106c5c06107e40979afb0c0fc939b4d2";

  Future<SourcesResponse?>getSource(String category)async{
    var url = Uri.https(baseUrl,"v2/top-headlines/sources",
    {
      "category":category,
    }
    );
    var response=await dio.getUri(url,options: Options(

    ));
    return SourcesResponse.fromJson(response.data);
  }
  Future<ArticelsResponse?>getArticels(String source)async{
    var url = Uri.https(baseUrl,"v2/everything",
    {
      "sources":source,
    }
    );
    var response=await dio.getUri(url,options: Options(

    ));
    return ArticelsResponse.fromJson(response.data);
  }
}
