@deprecated
import 'package:dio/dio.dart';

import 'package:newsapp/models/articels_response.dart';
import 'package:newsapp/models/sources_response.dart';

class ApiManager {
  final dio=Dio();
  final String baseUrl="newsapi.org";
  final String apikey="106c5c06107e40979afb0c0fc939b4d2";

  Future<SourcesResponse?>getSource(String category)async{
    var url = Uri.https(baseUrl,"v2/top-headlines/sources",
    {
      "category":category,
    }
    );
    var response=await dio.getUri(url,options: Options(
       headers: {
         "Authorization":apikey
       }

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
       headers: {
         "Authorization":apikey
       }

    ));
    return ArticelsResponse.fromJson(response.data);
  }
}
