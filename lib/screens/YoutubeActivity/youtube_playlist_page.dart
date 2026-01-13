import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/youtube_activity_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/common/youtube_api/youtube_api.dart';
import 'package:prottoy/models/arguments/youtube_playlist_arguments.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:provider/provider.dart';

class YoutubePlaylistPage extends StatefulWidget {
  static const String routeName = "YoutubePlaylistPage";

  final YoutubePlaylistArguments arguments;

  YoutubePlaylistPage({this.arguments});

  @override
  _YoutubePlaylistPageState createState() => _YoutubePlaylistPageState();
}

class _YoutubePlaylistPageState extends State<YoutubePlaylistPage> {
  ThemeProvider themeProvider;

  static String key = "AIzaSyCpY7S_LIOb1hJVqEvIC39quADmyL3ii68";
  //static String playlistId = "PLRodLxZ-JRYH5W6kqMq4im6TsXIY1hxtr";

  int maxResults = 15;

  YTAPIV3 ytApi;
  List<YT_API> ytResult = [];

  getYtResults(){
    ytApi.getPlaylistItems(widget.arguments.playListId).then((value){
      if(value!=null && value.isNotEmpty) {
        setState(() {
          ytResult.addAll(value);
        });
      }
    });
  }

  @override
  void initState() {
    ytApi = YTAPIV3(key, maxResults: maxResults);
    getYtResults();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 75,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LeftArrowWidget(
                            gradient: AppGradient.getColorGradient("default"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("${widget.arguments.playListTitle}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: ytResult.isNotEmpty? Column(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: ListView.separated(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        separatorBuilder: (context,index)=>SizedBox(height: 10,),
                        itemCount: ytResult.length,
                        itemBuilder: (_,index) {

                          if((ytResult.length-1) == index){

                            //next page
                            ytApi.nextPage().then((value) => {
                              if(value != null && value.isNotEmpty){

                                setState((){
                                  print( "Next Page Token ${ytApi.nextPageToken}");
                                  ytResult.addAll(value);
                                })

                              }
                            });
                          }

                          return YoutubeActivityWidget(themeProvider: themeProvider,youtubeVideo:YoutubeVideo(date: null,title: ytResult[index].title,description: ytResult[index].description,videoId: ytResult[index].videoId),);
                        }
                    ),
                  ),
                ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                //   children: [
                //     // MaterialButton(
                //     //     child: Text("<< Prev page",
                //     //       style: TextStyle(
                //     //           color: Colors.white
                //     //       ),
                //     //     ),
                //     //     color: Colors.blue,
                //     //     onPressed: (){
                //     //      ytApi.prevPage().then((value) => {
                //     //        if(value != null) {
                //     //          setState((){
                //     //            ytResult.addAll(value);
                //     //          })
                //     //         }
                //     //      });
                //     //
                //     //     }
                //     // ),
                //     MaterialButton(
                //         child: Text("Next page >>",
                //           style: TextStyle(
                //               color: Colors.white
                //           ),
                //         ),
                //         color: Colors.blue,
                //         onPressed: () async{
                //           ytApi.nextPage().then((value) => {
                //             if(value != null && value.isNotEmpty) {
                //               setState((){
                //                 ytResult.addAll(value);
                //               })
                //             }
                //           });
                //
                //         }
                //     ),
                //   ],
                // )
              ],
            ) : SpinKitCircle(color: themeProvider.themeColor().defaultColor,)
          )
        ],
      ),
    );
  }
}