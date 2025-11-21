import 'package:flutter/material.dart';
import 'package:newsapp/models/category_dm.dart';
import 'package:newsapp/presentation/news/news_view_model.dart';
import 'package:newsapp/presentation/view_deatils.dart';
import 'package:newsapp/widgets/artricels_card.dart';
import 'package:provider/provider.dart';

class NewsPage extends StatefulWidget{
  final CategoryDm categoryDm;

  const NewsPage({super.key ,required this.categoryDm});

  @override
  State<NewsPage> createState() => _NewsPageState();
}


class _NewsPageState extends State<NewsPage> {
  @override
  void initState() {
    viewModel.loadSources(widget.categoryDm);
    super.initState();
  }
  NewsViewModel viewModel=NewsViewModel();
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(value:viewModel,

      child: Column(
        children: [
          Consumer<NewsViewModel>(builder: (context, vm, child) {
            if(viewModel.errorMessage!=null){
              return Text(vm.errorMessage??" ");
            }
            else  if (viewModel.sources.isEmpty){
              return LinearProgressIndicator(color: Colors.black,);
            }
          else{
             return DefaultTabController(
                  initialIndex: viewModel.selectedIndex,

                  length: (viewModel.sources?.length)?? 0,
                  child:TabBar(
                      onTap: (index){
                        viewModel.loadArticels(viewModel.sources[index]);
                      },
                      dividerColor: Colors.transparent,
                      tabAlignment: TabAlignment.start,
                      unselectedLabelColor: Colors.white,
                      labelColor: Colors.white,

                      isScrollable: true,
                      padding:EdgeInsets.all(16) ,
                      tabs:(viewModel.sources??[]).map((e)=>
                          Text(e.name??" ")
                      ).toList()) );

            }

        }),
          Expanded(child: Consumer<NewsViewModel>(builder: (context, newsviewmodal, child) {
            if(viewModel.articelsErrorMessage!=null){
              return Center(child: Text(viewModel.articelsErrorMessage!),);
            }
            else if(viewModel.errorMessage==null && viewModel.articels==List.empty()){
              return Center(child: CircularProgressIndicator(),);

            }
            else{
              return ListView.separated(

              padding: EdgeInsets.all(16),
              itemBuilder: (context, index) => ArtricelsCard(articles:viewModel.articels[index],
                bottomSheetContent: ViewDeatils(articles: viewModel.articels[index],),),
              separatorBuilder: (context, index) =>SizedBox(height: 16,),
              itemCount:viewModel.articels.length );
  }
          } ,))

        ],
      ),
    );

  }


}
