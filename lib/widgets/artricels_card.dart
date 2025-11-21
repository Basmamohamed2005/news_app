import 'package:flutter/material.dart';
import 'package:newsapp/models/articels_response.dart';
import 'package:newsapp/presentation/view_deatils.dart';

class ArtricelsCard extends StatelessWidget {
  Articles articles;
  Widget bottomSheetContent;
  ArtricelsCard({
    required this.articles,
    required this.bottomSheetContent,

  });

  @override
  Widget build(BuildContext context) {
    return  InkWell(onTap: (){
      showDialog(
        context: context,
        builder: (context) => Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.only(top: 100, left: 16, right: 16),
          child: Column(mainAxisSize: MainAxisSize.min,
            children: [
            ViewDeatils(articles: articles)
          ],)
          ),

      );

    },
      child: Container(
        padding:  EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(width: 1,color: Colors.white)
        ),
        child: Column(
          children: [
            AspectRatio(
                aspectRatio:2381/1299 ,
                child: ClipRRect(borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    articles.urlToImage??" ",width: double.infinity,fit: BoxFit.cover,),
                )),
            SizedBox(height: 8,),
            Text(articles.title??" ",
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white),),
            SizedBox(height: 8,),
            Row(
              children: [
                Expanded(
                  child: Text(
                    " by:  ${articles.author ?? " "}",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),),

                ),
                Text(
                  " by:  ${articles.publishedAt ?? " "}",
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),),

              ],
            )

          ],
        ),

      ),
    );
  }
}
