import 'package:flutter/material.dart';
import 'package:newsapp/models/articels_response.dart';
import 'package:newsapp/presentation/view_full_articels.dart';

class ViewDeatils extends StatelessWidget {
  Articles articles;

   ViewDeatils({super.key,required this.articles});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),color: Colors.white),
      padding: EdgeInsets.all(16),
      child: Column(children: [

        Image.network(articles.urlToImage??" ",width: double.infinity,fit: BoxFit.cover,),
        SizedBox(height: 16,),
        Text(articles!.title??" ",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.black),),
        SizedBox(height: 16,),
        Container(width: double.infinity,
          child: FilledButton(style: FilledButton.styleFrom(backgroundColor: Color(0xff171717),shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
          padding: EdgeInsets.all(24),
          ),
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ViewFullArticels(
                     articles: articles,
                    ),
                  ),
                );

              }, child: Text("View Full Articel")),
        )

      ],),
    );

  }
}
