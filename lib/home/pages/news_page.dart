import 'package:flutter/material.dart';
import 'package:newsapp/data/api/api_client.dart';
import 'package:newsapp/data/api/api_manager.dart';
import 'package:newsapp/models/sources_response.dart';
import 'package:newsapp/models/articels_response.dart';
import 'package:newsapp/models/category_dm.dart';
import 'package:newsapp/ui/view_deatils.dart';
import 'package:newsapp/widgets/artricels_card.dart';

class NewsPage extends StatefulWidget{
  final CategoryDm categoryDm;

  const NewsPage({super.key ,required this.categoryDm});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  ArticelsResponse ?articelsResponse;
  String ?errorMessage;
  int index=0;



  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        FutureBuilder<SourcesResponse?>(
            future: ApiClient(buildDioObj()).getSources(widget.categoryDm.id),
            builder: (context, snapshot) {
              if(snapshot.connectionState==ConnectionState.waiting){
                return const Center(child:LinearProgressIndicator(color: Colors.black,),);
              }
              else if (snapshot.hasError){
                return  Center(child: Text(snapshot.error.toString()),);
              }
              else{
                var data =snapshot.data;
                if(data==null){
                  return
                    Center(child: Text("unable to load sources"),);
                }
                else if(data.message!=null){
                  return Center(
                    child: Text(data.message!),
                  );

                }
                else{
             if(errorMessage==null && articelsResponse==null){
               getArticels(data.sources?[0].id??" ");


                      }
                  return DefaultTabController(
                    initialIndex: index,

                      length: (data.sources?.length)?? 0,
                      child:TabBar(
                        onTap: (index){
                          getArticels(data.sources?[index].id??" ");
                          this.index=index;
                        },
                        dividerColor: Colors.transparent,
                        tabAlignment: TabAlignment.start,
                          unselectedLabelColor: Colors.white,
                          labelColor: Colors.white,

                          isScrollable: true,
                          padding:EdgeInsets.all(16) ,
                          tabs:(data.sources??[]).map((e)=>
                          Text(e.name??" ")
                      ).toList()) );
                }
              }

            },),
        Expanded(child: LayoutBuilder(builder: (context, constraints) {
          if(errorMessage==null && articelsResponse==null){
            return Center(child: CircularProgressIndicator(),);
          }
          else if (errorMessage!=null){
            return Center(child: Text(errorMessage!),);

          }
          else{

            var data=articelsResponse!.articles;

            return ListView.separated(

                padding: EdgeInsets.all(16),
                itemBuilder: (context, index) => ArtricelsCard(articles:data![index],bottomSheetContent: ViewDeatils(articles: data![index],),),
                separatorBuilder: (context, index) =>SizedBox(height: 16,),
                itemCount:data?.length??0 );
          }
        },
        )
        )
      ],
    );

  }
  Future<void>getArticels(String source)async{
    try{
      articelsResponse=await ApiManager().getArticels(source);

    }
    catch(e){
      errorMessage=e.toString();

    }
    finally{
      setState(() {

      });
    }
  }

}
