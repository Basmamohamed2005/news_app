import 'package:flutter/material.dart';
import 'package:newsapp/core/theme/app_Colors.dart';
import 'package:newsapp/home/home_navigator.dart';
import 'package:newsapp/home/home_view_model.dart';
import 'package:newsapp/home/pages/categories_page.dart';
import 'package:newsapp/presentation/news/news_page.dart';
import 'package:newsapp/models/category_dm.dart';
import 'package:newsapp/presentation/models/home_pages_types.dart';
import 'package:newsapp/presentation/search/search_view.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget  {
  static const String routeName="Home Screen";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>implements HomeNavigator {
  HomeViewModel viewModel=HomeViewModel();

  @override
  void initState() {
    viewModel.navigator = this;

    super.initState();
  }
  @override
  void dispose() {
      viewModel.navigator=null;
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(value: viewModel,
      child: Consumer<HomeViewModel>(
        builder:(context, value, child) =>  Scaffold(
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
                  value.ChangePage(HomePagesTypes.categoeris,category: null);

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

            title: Text(value.appBarTittle),
            centerTitle: true,
           actions: [IconButton(onPressed: () {
             value.navigateToSearcrhView();
           }, icon: Icon(Icons.search))],

          ),
          body:switch(value.homePagesTypes){
            HomePagesTypes.categoeris=>CategoriesPage(),
            HomePagesTypes.newsPage=>NewsPage(categoryDm: value.categoryDm!,)


        }

        ),
      ),
    );
  }

  @override
  void navigateToSeachView() {
    Navigator.pushNamed(context, SearchView.routeName);

  }
}
