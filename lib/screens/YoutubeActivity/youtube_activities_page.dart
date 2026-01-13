import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/youtube_activity_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/services/youtube_activity_services.dart';
import 'package:provider/provider.dart';

class YoutubeActivitiesPage extends StatefulWidget {
  static const String routeName = "YoutubeActivitiesPage";
  @override
  _YoutubeActivitiesPageState createState() => _YoutubeActivitiesPageState();
}

class _YoutubeActivitiesPageState extends State<YoutubeActivitiesPage> {
  ThemeProvider themeProvider;

  int limit = 10;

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
                          Text("Prottoy's Corner", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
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
            child: StreamBuilder(
              stream: YoutubeActivityServices.getYoutubeActivities(limit),
              builder: (context,snapshot){

                APIResponse<List<YoutubeVideo>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<YoutubeVideo> youtubeActivities = apiResponse.data;

                  if(youtubeActivities!=null){

                    return ListView.separated(
                      padding: EdgeInsets.only(top: 10,left: 15,right: 15,bottom: 20),
                      separatorBuilder: (context,index)=>SizedBox(height: 12,),
                      itemCount: youtubeActivities.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=youtubeActivities.length && index==(limit-1)){
                            if(mounted){
                              setState(() {
                                print(limit);
                                limit+=10;
                              });
                            }
                          }

                        });

                        return YoutubeActivityWidget(youtubeVideo: youtubeActivities[index], themeProvider: themeProvider);
                      },
                    );

                  }else{
                    return SizedBox();
                  }

                }else{
                  return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

