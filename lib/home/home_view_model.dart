import 'package:flutter/cupertino.dart';
import 'package:newsapp/home/home_navigator.dart';
import 'package:newsapp/models/category_dm.dart';
import 'package:newsapp/presentation/models/home_pages_types.dart';
import 'package:newsapp/presentation/search/search_view.dart';

class HomeViewModel extends ChangeNotifier{
  String appBarTittle = "news";
  late HomeNavigator navigator;
  HomePagesTypes homePagesTypes=HomePagesTypes.categoeris;
 List <CategoryDm> categoeris= CategoryDm.categories;
 CategoryDm? categoryDm;
  void ChangePage( HomePagesTypes pageType,{CategoryDm? category} ){
   appBarTittle= switch(pageType){
     HomePagesTypes.categoeris=>"news",
     HomePagesTypes.newsPage=>category!.name,

   };
    homePagesTypes=pageType;
    categoryDm=category;
    notifyListeners();

  }
  void navigateToSearcrhView(){
   navigator.navigateToSeachView();
  }

}