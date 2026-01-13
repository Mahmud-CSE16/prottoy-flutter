import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/math_solve_book.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Courses/components/math_solve_lesson_widget.dart';

// ignore: must_be_immutable
class MathSolveBookWidget extends StatefulWidget {
  MathSolveBookWidget({
    Key key,
    @required this.themeProvider,
    @required this.index,
    @required this.mathSolveBook,
    @required this.subject,
  }) : super(key: key);

  ThemeProvider themeProvider;
  int index;
  MathSolveBook mathSolveBook;
  SubjectCourse subject;

  @override
  _MathSolveBookWidgetState createState() => _MathSolveBookWidgetState();
}

class _MathSolveBookWidgetState extends State<MathSolveBookWidget> {

  bool isMore=false;

  List<Widget> lessonWidgets;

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

    lessonWidgets = <Widget>[];


    widget.mathSolveBook.lessons.sort((lesson1,lesson2)=>lesson1.serialNumber<=lesson2.serialNumber? 0:1);
    for(int i=0;i<widget.mathSolveBook.lessons.length;i++){

      lessonWidgets.add(MathSolveLessonWidget(themeProvider: widget.themeProvider, index: i, lesson: widget.mathSolveBook.lessons[i], subject: widget.subject));
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
            decoration: BoxDecoration(
              color: widget.themeProvider.themeColor().cardColor,
              borderRadius: BorderRadius.circular(10),
              boxShadow: widget.themeProvider.themeColor().smallShadow,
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
                  Expanded(child: Text(widget.mathSolveBook.name,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16),)),
                  SizedBox(width: 5,),
                  Column(
                    children: [
                      Text("${widget.mathSolveBook.lessons.length} lessons",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 13),),
                      SizedBox(height: 7,),
                      SvgPicture.asset(isMore?AppSvg.getPath("arrow-up"):AppSvg.getPath("arrow-down"),height: 15,),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if(isMore)Container(
            child: Column(
              children: lessonWidgets,
            ),
          )
        ],
      ),
    );
  }
}