import 'package:flutter/material.dart';
import 'package:newsapp/models/category_dm.dart';
import 'package:newsapp/widgets/category_card.dart';

class CategoriesPage extends StatelessWidget {
  final Function(int index ,CategoryDm category) onCategoryClick;


  CategoriesPage({required this.onCategoryClick});

  @override
  Widget build(BuildContext context) {

    return ListView.separated(
      itemBuilder:(context, index) {
        if (index==0){
          return Text("Good Morning\nHere is Some News For You",style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Colors.white));
        }
        else{
          return Categorycard(index: index-1, category: CategoryDm.categories[index-1], onCategoryClick: onCategoryClick,
          );
        }

      },
      itemCount:CategoryDm.categories.length+1,
      separatorBuilder:(context, index) => SizedBox(height: 16,),

    );
  }

}
