import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/watched_video_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/models/watched_video.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';

class RecentWatchedVideosPage extends StatefulWidget {
  static const String routeName = "RecentWatchedVideosPage";

  @override
  _RecentWatchedVideosPageState createState() => _RecentWatchedVideosPageState();
}

class _RecentWatchedVideosPageState extends State<RecentWatchedVideosPage> {

  ThemeProvider themeProvider;

  @override
  void dispose() {
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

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
                          Text("Recent Watched", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),),],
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
                stream: UserResultServices.getUserResult(),
                builder: (context, snapshot) {
                  APIResponse<UserResult> apiResponse = snapshot.data;

                  if (!snapshot.hasError && apiResponse != null) {
                    UserResult userResult = apiResponse.data;

                    if (userResult != null && userResult.watchedVideos!=null) {

                      List<WatchedVideo> videos = userResult.watchedVideos.values.toList();
                      videos.sort((video1,video2){
                        return video2.watchedTime.compareTo(video1.watchedTime);
                      });

                      return ListView.separated(
                        separatorBuilder: (context,index)=>SizedBox(height: 2,),
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                        itemCount: videos.length,
                        itemBuilder: (context,index){
                          return WatchedVideoWidget(themeProvider: themeProvider, watchedVideo: videos[index],);
                        },
                      );
                    }
                  }

                  return SizedBox();
                }
            ),
          ),
        ],
      ),
    );
  }

}
