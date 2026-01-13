import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/delete_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/math_solve_book.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/my_routine.dart';
import 'package:prottoy/screens/Courses/components/lesson_video_widget.dart';
import 'package:prottoy/screens/MyRoutine/components/edit_routine_dialog.dart';
import 'package:prottoy/screens/MyRoutine/components/make_routine_dialog.dart';
import 'package:prottoy/services/my_routine_services.dart';

// ignore: must_be_immutable
class MathSolveLessonWidget extends StatefulWidget {
  MathSolveLessonWidget({
    Key key,
    @required this.themeProvider,
    @required this.index,
    @required this.lesson,
    @required this.subject,
  }) : super(key: key);

  ThemeProvider themeProvider;
  int index;
  Lesson lesson;
  SubjectCourse subject;

  @override
  _MathSolveLessonWidgetState createState() => _MathSolveLessonWidgetState();
}

class _MathSolveLessonWidgetState extends State<MathSolveLessonWidget> {

  bool isMore=false;

  List<Widget> videoWidgets;

  @override
  void initState() {
    super.initState();

    if(widget.index==0){
      setState(() {
        isMore = true;
      });
    }

  }

  @override
  Widget build(BuildContext context) {

    videoWidgets = <Widget>[];
    

    for(int i=0;i<widget.lesson.videos.length;i++){

      videoWidgets.add(LessonVideoWidget(lessonNumber: widget.index, videoNumber:i,themeProvider: widget.themeProvider,course:widget.subject,lessonVideo: widget.lesson.videos[i]));
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal:0,vertical: 5),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
            decoration: BoxDecoration(
              color: widget.themeProvider.themeColor().cardColor.withOpacity(.7),
              borderRadius: BorderRadius.circular(10),
              gradient: AppGradientTransparent.getColorGradient(widget.subject.name),
            ),
            child: InkWell(
              onTap: (){
                setState(() {
                  isMore = !isMore;
                });
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: Text(widget.lesson.name,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13),)),
                  SizedBox(width: 5,),
                  Column(
                    children: [
                      Text("${widget.lesson.videos.length} videos",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 10),),
                      SizedBox(height: 5,),
                      SvgPicture.asset(isMore?AppSvg.getPath("arrow-up"):AppSvg.getPath("arrow-down"),height: 12,),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if(isMore)Container(
            margin: EdgeInsets.symmetric(horizontal: 5),
            child: Column(
              children: videoWidgets,
            ),
          )
        ],
      ),
    );
  }
}