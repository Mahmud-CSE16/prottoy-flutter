import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/live_exam.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/common/components/video_widget.dart';
import 'package:provider/provider.dart';

class LiveExamVideosPage extends StatefulWidget {
  static const String routeName = "LiveExamVideosPage";

  final LiveExam liveExam;
  LiveExamVideosPage({this.liveExam});

  @override
  _LiveExamVideosPageState createState() => _LiveExamVideosPageState();
}

class _LiveExamVideosPageState extends State<LiveExamVideosPage> {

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
            height: 120,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("Exam"),height: 120, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 85,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LeftArrowWidget(
                            gradient: AppGradient.getColorGradient("exam"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 10,),
                          Text("${widget.liveExam.title}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w600),),
                          Text("Live exam videos", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 13, fontWeight: FontWeight.w600),),],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: Builder(
              builder: (context){

                if (widget.liveExam.videos != null && widget.liveExam.videos.isNotEmpty){

                  List<String> videos = widget.liveExam.videos;

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                    itemCount: videos.length,
                    itemBuilder: (context,index){
                      return VideoWidget(themeProvider: themeProvider,videoID: videos[index]);
                    },
                  );

                 /* List<Widget> videoWidgets = [];

                  //add video widget
                  videoWidgets.addAll(videos.map((videoId){
                    return VideoWidgetWithOutSubjectID(themeProvider: themeProvider,videoID: videoId);
                  }).toList());
                  return SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                      child: Column(
                        children: videoWidgets,
                      ),
                    ),
                  );*/
                }else{
                  return SizedBox();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

}
