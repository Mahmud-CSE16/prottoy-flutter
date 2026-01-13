import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_exam_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Courses/crashCourse/pdf_viewer_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/models/theory_topic.dart';
import 'package:prottoy/screens/Courses/components/course_video_widget.dart';
import 'package:prottoy/screens/Exam/course_practice/course_practice_exam_page.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

// ignore: must_be_immutable
class TheoryTopicWidget extends StatefulWidget {
  TheoryTopicWidget({
    Key key,
    @required this.themeProvider,
    @required this.index,
    @required this.theoryTopic,
    @required this.subject,
    @required this.chapterNum,
  }) : super(key: key);

  ThemeProvider themeProvider;
  int index;
  TheoryTopic theoryTopic;
  SubjectCourse subject;
  int chapterNum;

  @override
  _TheoryTopicWidgetState createState() => _TheoryTopicWidgetState();
}

class _TheoryTopicWidgetState extends State<TheoryTopicWidget> {

  SubscriptionProvider subscriptionProvider;
  CurrentUserProvider currentUserProvider;

  bool isMore=false;

  List<Widget> courseWidgets;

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

    subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);

    courseWidgets = [];
    

    //add Videos Widgets
    for(int i=0;i<widget.theoryTopic.videos.length;i++){
      courseWidgets.add(CourseVideoWidget(topicNumber: widget.index,videoNumber: i,themeProvider: widget.themeProvider,course: widget.subject, videoID: widget.theoryTopic.videos[i]));
    }

    //add Sheet Widget
    for(int i=0;i<widget.theoryTopic.lectureSheets.length;i++){
      LectureSheet lectureSheet = widget.theoryTopic.lectureSheets[i];
      courseWidgets.add(InkWell(
        onTap: (){
          if(isCourseSubscribed(widget.subject)) {
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>PDFViewerPage(pdfLink: lectureSheet.link, title: lectureSheet.title+" | "+widget.theoryTopic.name+" | "+ widget.subject.id)));
          }else{
            DefaultDialogs(context: context).showDialog(text: "This is paid content. Please see our subscription plan.",onSubmitText: "See Plan",onSubmit: (){
              Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
            });
          }

        },
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(vertical: 10),
          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
          decoration: BoxDecoration(
            color: widget.themeProvider.themeColor().cardColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: widget.themeProvider.themeColor().smallShadow,
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(13),
                margin: EdgeInsets.only(bottom: 5,top: 5,right: 5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppGradient.getColorGradient("default"),
                  boxShadow: widget.themeProvider.themeColor().wideShadow,
                ),
                child:  SvgPicture.asset(DrawerSvg.getPath("myRoutine"),color: Colors.white,height: 22,),
              ),
              SizedBox(width: 5,),
              Expanded(
                child: Text("${lectureSheet.title}", style: TextStyle(color: widget.themeProvider.themeColor().textColor,fontSize: 14,fontWeight: FontWeight.w600),),
              ),
            ],
          ),
        ),
      ));
    }


    //add Link Widget
    for(int i=0;i<widget.theoryTopic.links.length;i++){
      Link link = widget.theoryTopic.links[i];
      courseWidgets.add(InkWell(
        onTap: () async {
          if(isCourseSubscribed(widget.subject)) {
            //Navigator.of(context).push(MaterialPageRoute(builder: (context)=>PDFViewerPage(pdfLink: link.link, title: link.title)));
            if (await canLaunch(link.link)) {
              await launch(link.link);
            }
          }else{
            DefaultDialogs(context: context).showDialog(text: "This is paid content. Please see our subscription plan.",onSubmitText: "See Plan",onSubmit: (){
              Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
            });
          }

        },
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(vertical: 10),
          padding: EdgeInsets.symmetric(horizontal: 7,vertical: 5),
          decoration: BoxDecoration(
            color: widget.themeProvider.themeColor().cardColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: widget.themeProvider.themeColor().smallShadow,
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(13),
                margin: EdgeInsets.only(top: 5,bottom: 5,right: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppGradient.getColorGradient("default"),
                  boxShadow: widget.themeProvider.themeColor().wideShadow,
                ),
                child:  SvgPicture.asset(HomeFeatureIcon.getPath("testYourself"),color: Colors.white,height: 20,),
              ),
              SizedBox(width: 2,),
              Expanded(
                child: Text("${link.title}", style: TextStyle(color: widget.themeProvider.themeColor().textColor,fontSize: 14,fontWeight: FontWeight.w600),),
              ),
            ],
          ),
        ),
      ));
    }



    //add Exam Widget
    courseWidgets.add((widget.theoryTopic.questions!=null && widget.theoryTopic.questions.isNotEmpty) ? InkWell(
      onTap: (){
        if(widget.theoryTopic.questions!=null && widget.theoryTopic.questions.isNotEmpty){
          List<String> questions = widget.theoryTopic.questions.map((question) => question.toString()).toList();

          questions.shuffle();

          Navigator.of(context).pushNamed(CoursePracticeExamPage.routeName,arguments: CourseExamArguments(subject: widget.subject,selectedChapters: widget.chapterNum==null? <int>[].toSet():[widget.chapterNum].toSet(),level: Level(name: "College Admission",numberOfQuestions: questions.length >30? 30:questions.length,negativeMarks: 0,positiveMarks: 1,timeForEachQuestionInMinute: 1),questions: questions.length >30? questions.sublist(0,30):questions));
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
        decoration: BoxDecoration(
          color: widget.themeProvider.themeColor().cardColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: widget.themeProvider.themeColor().smallShadow
        ),
        child: Row(
          children: [
            Image.asset(SubjectIcon.getPath(widget.subject.name),width: 60,),
            SizedBox(width: 5,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Take Exam",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
                  Text("Total Questions: ${widget.theoryTopic.questions.length >30? 30: widget.theoryTopic.questions.length}",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),),
                ],
              ),
            ),
            SizedBox(width: 5,),
            RightArrowWidget(),
          ],
        ),
      ),
    ):SizedBox());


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
                  Expanded(child: Text(widget.theoryTopic.name,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 13),)),
                  SizedBox(width: 5,),
                  Column(
                    children: [
                      Text("${widget.theoryTopic.videos.length} videos",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 10),),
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
              children: courseWidgets,
            ),
          )
        ],
      ),
    );
  }
}