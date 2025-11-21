import 'package:flutter/material.dart';
import 'package:newsapp/models/articels_response.dart';
import 'package:url_launcher/url_launcher.dart';

class ViewFullArticels extends StatelessWidget {
  Articles articles;

  static const String routeName="ViewFullArticel";

   ViewFullArticels({super.key,required this.articles});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(backgroundColor: Colors.white,
        body: Padding(padding: EdgeInsetsGeometry.all(20),
          child: ListView(

              children: [
                SizedBox(height: 16,),
                Text(articles.title??" ",style: Theme.of(context)
                    .textTheme.titleLarge!.copyWith(color: Colors.black),),
                SizedBox(height: 16,),
                Text(articles.description??" ",style: Theme.of(context)
            .textTheme.bodySmall!.copyWith(color: Colors.grey),),
                SizedBox(height: 16,),
                Row(
                  children: [
                    Text("By",style: Theme.of(context)
                      .textTheme.bodySmall!.copyWith(color: Colors.grey),textAlign: TextAlign.start,),
                    Text(articles.author??" ",style: Theme.of(context)
                    .textTheme.bodySmall!.copyWith(color: Colors.blueAccent,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blueAccent,
                    decorationThickness: 2,
                  ),textAlign: TextAlign.start,),

                  ],
                ),
                SizedBox(height: 16,),

                Image.network(articles.urlToImage??" "),
                Divider(thickness: 1,color: Colors.grey,),
                Text(articles.content??" ",style: Theme.of(context)
                    .textTheme.titleMedium!.copyWith(color: Colors.black),),
                TextButton(
                    onPressed: () {
                      launchUrl(Uri.parse(articles.url!));
                      print(articles.url);
                    },
                    child: Text("Read More" ,style: TextStyle(color: Colors.blueAccent,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blueAccent
                      ,
                    ),)
                )




              ],
          ),
        )
      ),
    );
  }
}
