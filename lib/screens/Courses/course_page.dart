import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/course_important_singleton.dart';
import 'package:prottoy/screens/Courses/tabs/board_question_tab.dart';
import 'package:prottoy/screens/Courses/tabs/math_solve_tab.dart';
import 'package:prottoy/screens/Courses/tabs/outline_tab.dart';
import 'package:prottoy/screens/Courses/tabs/short_technique_tab.dart';
import 'package:prottoy/screens/Courses/tabs/theory_tab.dart';
import 'package:provider/provider.dart';

class CoursePage extends StatefulWidget {
  static const String routeName = "course_page";

  final CourseArguments arguments;

  const CoursePage({Key key, this.arguments}) : super(key: key);

  @override
  _CoursePageState createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  CourseIsImportantProvider courseIsImportantProvider;
  ThemeProvider themeProvider;
  Map<String,bool> tabs =  {"Outline":true, "Theory":true, "Math Solve":true,"Board Questions":true,"Short Technique":true};
  List<Widget> pages = [];

  PageController _pageController;
  int _tabIndex=0;
  ScrollController _tabScrollController = ScrollController();

  //getTabs
  List<Widget> getTabs(){
    List<Widget> tabWidgets = [];
    List<String> selectedTabs = tabs.keys.toList();


    for(int i=0 ;i<selectedTabs.length;i++){
      Widget widget1 = CourseTab(tabName: selectedTabs[i],isSelected: _tabIndex == i,subject: SubjectCourse.getSubject(widget.arguments.subject.name), themeProvider: themeProvider,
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

  @override
  void initState() {
    super.initState();
    _pageController = new PageController(initialPage: _tabIndex);

    print(widget.arguments.chapter.tabs);


    widget.arguments.chapter.tabs.forEach((key1, value1) {
      tabs.removeWhere((key2, value2) => (key1==key2) && !value1);
    });


    pages.addAll(tabs.keys.map((tab){
      switch(tab){
        case "Outline": {
          return OutlineTab(arguments: widget.arguments,);
        }
        case "Theory": {
          return TheoryTab(arguments: widget.arguments);
        }
        case "Math Solve": {
          return MathSolveTab(arguments: widget.arguments);
        }
        case "Board Questions": {
          return BoardQuestionsTab(arguments: widget.arguments);
        }
        case "Short Technique": {
          return ShortTechniqueTab(arguments: widget.arguments);
        }
        default :{
          return Center(child: Text("Some error occurred"),);
        }
      }
    }));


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
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _tabScrollController,
                    child: Row(
                      children: getTabs(),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (value){
                        setState(() {
                          _tabIndex = value;
                          _tabScrollController.animateTo((70.0 * _tabIndex),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                        });
                      },
                      children: pages,
                    ),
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
