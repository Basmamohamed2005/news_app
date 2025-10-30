import 'package:flutter/material.dart';
import 'package:newsapp/models/articels_response.dart';

class ArtricelsCard extends StatelessWidget {
  Articles articles;

  ArtricelsCard(this.articles);

  @override
  Widget build(BuildContext context) {
    return  Container(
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

    );
  }
}
