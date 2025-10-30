import 'package:flutter/material.dart';
import 'package:newsapp/core/theme/app_Colors.dart';
import 'package:newsapp/data/api/api_manager.dart';
import 'package:newsapp/home/pages/categories_page.dart';
import 'package:newsapp/home/pages/news_page.dart';
import 'package:newsapp/models/category_dm.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName="Home Screen";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String appBarTittle = "Home";
  int index = -1;
  CategoryDm?categoryDm;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: AppColors.black,
        surfaceTintColor: AppColors.black,
        shadowColor: AppColors.black,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 200,
              color: AppColors.white,
              child: Center(child: Text("News App",style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold,color: Colors.black)),

            )
            ),
            ListTile(onTap: (){
              //todo navigate to home page
              appBarTittle="home";
              setState(() {
                index=-1;
              });
            },
              leading: Icon(Icons.home),
              title: Text("Home"),
            ),
            Divider()
          ],
        ),
      ),


      appBar: AppBar(
        foregroundColor: AppColors.white,

        title: Text(appBarTittle),
        centerTitle: true,

      ),
      body:index==-1? CategoriesPage(onCategoryClick:
        ChangePage
        ,) :NewsPage(categoryDm: categoryDm!,),

    );
  }
  void ChangePage( int index ,CategoryDm category){
    this.index=index;
    categoryDm=category;
    appBarTittle=category.name;
    setState(() {

    });

  }
}
