import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/core/theme/app_Colors.dart';
import 'package:newsapp/models/category_dm.dart';

class Categorycard extends StatelessWidget {
  final int index;
  final CategoryDm category;
  final Function(int index ,CategoryDm category) onCategoryClick;


  Categorycard({required this.index, required this.category ,required this.onCategoryClick} );

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onCategoryClick(index,category);
      },
      child: AspectRatio(
        aspectRatio:2381/1299 ,
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
              image: DecorationImage(image: AssetImage(category.image))),
          child: Column(crossAxisAlignment: index.isEven? CrossAxisAlignment.end:CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
      
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(category.name,style: Theme.of(context).textTheme.titleLarge,),
      
              ),
              
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(36),
                    color: Colors.black.withAlpha(70)),
                  child: Row(mainAxisSize: MainAxisSize.min,
                    children: [
                      if(!(index.isEven))
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text("View All"),
                        ),
                    Container( padding: EdgeInsets.all(16),
                  
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                      color: Colors.black
                    ),
                        child: Icon(index.isEven? Icons.arrow_forward_ios  :
                        Icons.arrow_back_ios_new ,color: Colors.white, )),
                      if(index.isEven)
                       Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text("View All"),
                      )
      
                  
                  ],),
                ),
              )
      
            ],
          ),
        ),
      ),
    );
  }
}
