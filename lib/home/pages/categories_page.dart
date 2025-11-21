import 'package:flutter/material.dart';
import 'package:newsapp/home/home_view_model.dart';
import 'package:newsapp/models/category_dm.dart';
import 'package:newsapp/presentation/models/home_pages_types.dart';
import 'package:newsapp/widgets/category_card.dart';
import 'package:provider/provider.dart';

class CategoriesPage extends StatelessWidget {



  @override
  Widget build(BuildContext context) {

    return Consumer<HomeViewModel>(
      builder: (context, value, child) => ListView.separated(
        itemBuilder:(context, index) {
          if (index==0){
            return Text("Good Morning\nHere is Some News For You",style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Colors.white));
          }
          else{
            return Categorycard(index: index-1, category: CategoryDm.categories[index-1],
              onCategoryClick: (){
              value.ChangePage(HomePagesTypes.newsPage,category:value.categoeris[index-1] );
              },
            );
          }

        },
        itemCount:CategoryDm.categories.length+1,
        separatorBuilder:(context, index) => SizedBox(height: 16,),

      ),
    );
  }

}
