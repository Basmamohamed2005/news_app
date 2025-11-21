import 'package:flutter/foundation.dart';
import 'package:newsapp/data/api/api_client.dart';
import 'package:newsapp/models/articels_response.dart';
import 'package:newsapp/models/category_dm.dart';
import 'package:newsapp/models/sources_response.dart';

class NewsViewModel extends ChangeNotifier {
  ApiClient apiClient=ApiClient(buildDioObj());
  List<Sources>sources=[];
  String ?errorMessage;
  int selectedIndex=0;
  Future<void>loadSources(CategoryDm category)async{
    try{
      var response =await apiClient.getSources(category.id);
      if(response.message!=null){
        errorMessage=response.message;
      }
      else{
        sources=response.sources??[];
        loadArticels(sources.first);

      }

    }
    catch(e){
      errorMessage=e.toString();


    }
    finally{
      notifyListeners();
    }

  }

  List<Articles>articels=[];
  String ?articelsErrorMessage;
  Future<void>loadArticels(Sources Source)async{
    try{
      var responseArt =await apiClient.getArticels(Source.id?? " ");
      if(responseArt.message!=null){
        articelsErrorMessage=responseArt.message;
      }
      else{
        articels= responseArt.articles??[];
      }

    }
    catch(e){
    articelsErrorMessage=e.toString();


    }
    finally{
      notifyListeners();
    }

  }


}