import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/screens/Courses/components/course_video_widget.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:provider/provider.dart';


class BoardQuestionsTab extends StatefulWidget {

  final CourseArguments arguments;

  BoardQuestionsTab({@required this.arguments});

  @override
  _BoardQuestionsTabState createState() => _BoardQuestionsTabState();
}

class _BoardQuestionsTabState extends State<BoardQuestionsTab> with AutomaticKeepAliveClientMixin {

  ThemeProvider themeProvider;
  SubscriptionProvider subscriptionProvider;
  CurrentUserProvider currentUserProvider;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    // print(widget.arguments.chapter.name);

    themeProvider = Provider.of<ThemeProvider>(context);
    subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);


    return Scaffold(
      body: Builder(
        builder: (context){

          return StreamBuilder(
            stream: CourseServices.getBoardQuestions(widget.arguments),
            builder: (context,snapshot){
              APIResponse<List<String>> apiResponse = snapshot.data;

              if(!snapshot.hasError && apiResponse != null) {
                List<String> videos = apiResponse.data;

                if (videos != null){

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                    itemCount: videos.length,
                    itemBuilder: (context,index){
                      return CourseVideoWidget(topicNumber: 0,videoNumber: index,themeProvider: themeProvider,course: widget.arguments.subject, videoID: videos[index]);
                    },
                  );

                }else{
                  return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                          SizedBox(height: 10,),
                          Text("",style: TextStyle(fontSize: 16),),
                          SizedBox(height: 150,),
                        ],
                      )
                  );
                }

              }else{
                return Center(child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,));
              }
            },
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;

}
