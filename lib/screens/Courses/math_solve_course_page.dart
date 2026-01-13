import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/math_solve_book.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Courses/components/math_solve_book_widget.dart';
import 'package:prottoy/screens/Courses/components/math_solve_lesson_widget.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:prottoy/singleton/course_important_singleton.dart';
import 'package:prottoy/screens/Courses/tabs/board_question_tab.dart';
import 'package:prottoy/screens/Courses/tabs/math_solve_tab.dart';
import 'package:prottoy/screens/Courses/tabs/outline_tab.dart';
import 'package:prottoy/screens/Courses/tabs/short_technique_tab.dart';
import 'package:prottoy/screens/Courses/tabs/theory_tab.dart';
import 'package:provider/provider.dart';

class MathSolveCoursePage extends StatefulWidget {
  static const String routeName = "math_solve_course_page";

  final CourseArguments arguments;

  const MathSolveCoursePage({Key key, this.arguments}) : super(key: key);

  @override
  _MathSolveCoursePageState createState() => _MathSolveCoursePageState();
}

class _MathSolveCoursePageState extends State<MathSolveCoursePage> {
  CourseIsImportantProvider courseIsImportantProvider;
  ThemeProvider themeProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {

      final settings = await Hive.openBox('settings');

      bool isDisclaimerShowed = settings.get('Disclaimer${widget.arguments.subject.id}Showed') ?? false;

      /// Disclaimer
      if(!isDisclaimerShowed && isCourseSubscribed(widget.arguments.subject)){
        DefaultDialogs(context: context).showDialog(title:"Disclaimer",text: "☞ কোর্সের প্রচুর কন্টেন্টের মাঝে কিছু ভিডিও মিসিং বা অস্পষ্ট থাকতে পারে।\n\n☞ আমাদের কন্টেন্ট টিম ১ম পত্রের ডিফেক্ট ভিডিওগুলো নিয়ে প্রতিনিয়ত কাজ করছে এবং খুব দ্রুতই আমরা আমাদের পরবর্তী কোর্স কন্টেন্টগুলো আপলোড দিবো।\n\n☞ লাইটবোর্ডের কন্টেন্টগুলো স্পষ্ট দেখতে ফুল স্ক্রিন ও স্ক্রিনের ব্রাইটনেস বাড়িয়ে দেখতে হবে।",onSubmitText: "Okay",onSubmit: () async {
          final settings = await Hive.openBox('settings');
          settings.put('Disclaimer${widget.arguments.subject.id}Showed',true);
          Navigator.of(context).pop();
        });
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    courseIsImportantProvider = Provider.of<CourseIsImportantProvider>(context);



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
                  child: Image.asset(ScreenTopRightBG.getPath(widget.arguments.subject.name),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient(widget.arguments.subject.name),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text(widget.arguments.chapter.name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w400),)
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  right: 20,
                  top: 35,
                  child: InkWell(
                    onTap: (){
                      setState(() {
                        courseIsImportantProvider.toggleImportant();
                      });
                    },
                    child: SvgPicture.asset(courseIsImportantProvider.isImportant? AppSvg.getPath("star"):AppSvg.getPath("star-outline"),height: 30, width: 30,)),
                )
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: Container(
              width: double.infinity,
              // child: MathSolveTab(arguments: widget.arguments),
              child: StreamBuilder(
                stream: CourseServices.getMathSolve("/Courses/Subjects/${widget.arguments.subject.subjectId}/${widget.arguments.chapter.id}/MathSolve",widget.arguments.subject.book),
                builder: (context, AsyncSnapshot<APIResponse<MathSolveBook>> snapshot){
                  if(snapshot.data != null){
                    MathSolveBook mathSolveBook = snapshot.data.data;
                    if(mathSolveBook !=null){
                      // return SingleChildScrollView(child: MathSolveBookWidget(themeProvider: themeProvider, index: 0, mathSolveBook: mathSolveBook,subject: widget.arguments.subject,));

                      List<Widget> lessonWidgets = <Widget>[];


                      mathSolveBook.lessons.sort((lesson1,lesson2)=>lesson1.serialNumber<=lesson2.serialNumber? 0:1);
                      for(int i=0;i<mathSolveBook.lessons.length;i++){

                        lessonWidgets.add(MathSolveLessonWidget(themeProvider: themeProvider, index: i, lesson: mathSolveBook.lessons[i], subject: widget.arguments.subject));
                      }

                      return SingleChildScrollView(child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                        child: Column(
                          children: lessonWidgets,
                        ),
                      ));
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
                    return Center(child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,),);
                  }
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
