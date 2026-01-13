import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/select_offline_center_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/college_admission_course.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/college_admission_course_services.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:prottoy/singleton/course_important_singleton.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/tabs/college_admission_course_outline_tab.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/tabs/college_admission_course_theory_tab.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:provider/provider.dart';

class CollegeAdmissionCoursePage extends StatefulWidget {
  static const String routeName = "CollegeAdmissionCoursePage";

  final CollegeAdmissionCourse subject;

  const CollegeAdmissionCoursePage({Key key, this.subject}) : super(key: key);

  @override
  _CollegeAdmissionCoursePageState createState() => _CollegeAdmissionCoursePageState();
}

class _CollegeAdmissionCoursePageState extends State<CollegeAdmissionCoursePage> {
  CourseIsImportantProvider courseIsImportantProvider;
  ThemeProvider themeProvider;
  Map<String,bool> tabs =  {"Outline":true, "Theory":true, /*"Math Solve":true,"Board Questions":true,"Short Technique":true*/};
  List<Widget> pages = [];

  PageController _pageController;
  int _tabIndex=0;
  ScrollController _tabScrollController = ScrollController();

  //getTabs
  List<Widget> getTabs(){
    List<Widget> tabWidgets = [];
    List<String> selectedTabs = tabs.keys.toList();


    for(int i=0 ;i<selectedTabs.length;i++){
      Widget widget1 = CourseTab(tabName: selectedTabs[i],isSelected: _tabIndex == i,subject: SubjectCourse(subjectId: widget.subject.id,name: widget.subject.name), themeProvider: themeProvider,
        onTap: (){
          _pageController.jumpToPage(i);
          setState(() {
            _tabIndex = i;
          });
        },);
      tabWidgets.add(widget1);
    }

    return tabWidgets;
  }

  void selectOfflineCenter(){
    if(isCourseSubscribed(SubjectCourse(id: widget.subject.id,level: "CollegeAdmission", name: widget.subject.name))){

      CollegeAdmissionCourseServices.getCollegeAdmissionOfflineCenter(CurrentUserProvider().getUser().uid).listen((userCenter) {
        if(userCenter.data == null){
          SubscriptionServices.getSubscriptionCourse("CollegeAdmission").listen((response) {
            if(response.data!=null && response.data.isOfflineActive){
              WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                SelectOfflineCenterDialog(context: context).showDialog(course: response.data);
              });
            }
          });
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _pageController = new PageController(initialPage: _tabIndex);

    print(widget.subject.id);

    selectOfflineCenter();


    widget.subject.tabs.forEach((key1, value1) {
      tabs.removeWhere((key2, value2) => (key1==key2) && !value1);
    });


    pages.addAll(tabs.keys.map((tab){
      switch(tab){
        case "Outline": {
          return CollegeAdmissionCourseOutlineTab(subject: SubjectCourse(id: widget.subject.id,level: "CollegeAdmission", name: widget.subject.name),);
        }
        case "Theory": {
          return CollegeAdmissionCourseTheoryTab(subject: SubjectCourse(id: widget.subject.id,level: "CollegeAdmission", name: widget.subject.name),);
        }
        default :{
          return Center(child: Text("Some error occurred"),);
        }
      }
    }));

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
                  child: Image.asset(ScreenTopRightBG.getPath(widget.subject.name),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient(widget.subject.name),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text(widget.subject.name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w400),)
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
              child: Column(
                children: [
                  // SingleChildScrollView(
                  //   scrollDirection: Axis.horizontal,
                  //   controller: _tabScrollController,
                  //   child: Row(
                  //     children: getTabs(),
                  //   ),
                  // ),
                  // SizedBox(height: 10,),
                  Expanded(
                    child: CollegeAdmissionCourseTheoryTab(subject: SubjectCourse(id: widget.subject.id,level: "CollegeAdmission", name: widget.subject.name),)
                    // PageView(
                    //   controller: _pageController,
                    //   onPageChanged: (value){
                    //     setState(() {
                    //       _tabIndex = value;
                    //       _tabScrollController.animateTo((70.0 * _tabIndex),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                    //     });
                    //   },
                    //   children: pages,
                    // ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
