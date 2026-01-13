import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/models/theory_topic.dart';
import 'package:prottoy/screens/Courses/components/theory_topic_widget.dart';
import 'package:prottoy/services/college_admission_course_services.dart';
import 'package:provider/provider.dart';


class CollegeAdmissionCourseTheoryTab extends StatefulWidget {

  final SubjectCourse subject;

  CollegeAdmissionCourseTheoryTab({@required this.subject});

  @override
  _CollegeAdmissionCourseTheoryTabState createState() => _CollegeAdmissionCourseTheoryTabState();
}

class _CollegeAdmissionCourseTheoryTabState extends State<CollegeAdmissionCourseTheoryTab> with AutomaticKeepAliveClientMixin {

  ThemeProvider themeProvider;
  SubscriptionProvider subscriptionProvider;
  CurrentUserProvider currentUserProvider;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    print(widget.subject.id);

    themeProvider = Provider.of<ThemeProvider>(context);
    subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);

    return Scaffold(
      body: Builder(
        builder: (context){
          return StreamBuilder(
            stream: CollegeAdmissionCourseServices.getCollegeAdmissionTheory(widget.subject),
            builder: (context,snapshot){
              APIResponse<List<TheoryTopic>> apiResponse = snapshot.data;

              if(!snapshot.hasError && apiResponse != null) {
                List<TheoryTopic> topics = apiResponse.data;

                if (topics != null){
                  List<Widget> topicWidgets=[];


                  for(int i = 0;i<topics.length;i++){
                    topicWidgets.add(TheoryTopicWidget(themeProvider: themeProvider, index: i, theoryTopic: topics[i], subject: widget.subject, chapterNum: null));
                  }


                  return SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.only(left: 15,right: 15,bottom: 30),
                      child: Column(
                        children: topicWidgets,
                      ),
                    ),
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

