import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/question_bank_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/previous_year.dart';
import 'package:prottoy/screens/QuestionBank/mcq_question_bank/mcq_questions_page.dart';
import 'package:prottoy/screens/QuestionBank/written_question_bank/written_questions_page.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class QuestionBankChaptersPage extends StatefulWidget {
  static const String routeName = "question_bank_chapters_page";

  final QuestionBankArguments arguments;


  QuestionBankChaptersPage({this.arguments});

  @override
  _QuestionBankChaptersPageState createState() => _QuestionBankChaptersPageState();
}

class _QuestionBankChaptersPageState extends State<QuestionBankChaptersPage> {

  ThemeProvider themeProvider;
  String questionType = "MCQ";

  int pageIndex = 0;

  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  PageController _pageController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void initState() {
    super.initState();

    _pageController = PageController(initialPage: pageIndex);
  }



  @override
  Widget build(BuildContext context) {

    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);


    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        key: _scaffoldKey,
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
                      height: 67,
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
                            SizedBox(height: 10,),
                            Text("${widget.arguments.subject.name} (${widget.arguments.level})", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 15,bottom: 10,
                    child: Container(
                      padding: EdgeInsets.only(left: 10,right:4,top: 1,bottom: 3),
                      decoration: BoxDecoration(
                          gradient: AppGradient
                              .getColorGradient(widget.arguments.subject.name),
                          borderRadius: BorderRadius.circular(5)
                      ),
                      child: DropdownButton<String>(
                        isDense: true,
                        iconEnabledColor: AppColor.defaultColor,
                        underline: SizedBox(),
                        items: ["MCQ","Written"].map((String value) {
                          return DropdownMenuItem(
                            child: Text(value, style: TextStyle(
                                color: themeProvider
                                    .themeColor()
                                    .textColor,
                                fontSize: 15,
                                fontWeight: FontWeight.w500),),
                            value: value,
                          );
                        }).toList(),
                        onChanged: (String value) {
                          setState(() {
                            questionType = value;
                          });
                        },
                        value: questionType,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical:10.0,horizontal: 15),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        _pageController.animateToPage(0, duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 500),
                        padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                        decoration: BoxDecoration(
                            color: pageIndex == 0? Colors.grey:Colors.grey.withOpacity(.4),
                            gradient: AppGradient.getColorGradient(widget.arguments.subject.name),
                            borderRadius: BorderRadius.circular(5)
                        ),
                        child: Center(child: Text("Chapters", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),)),
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        _pageController.animateToPage(1, duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 500),
                        padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                        decoration: BoxDecoration(
                            color: pageIndex == 1? Colors.grey:Colors.grey.withOpacity(.4),
                            gradient: AppGradient.getColorGradient(widget.arguments.subject.name),
                            borderRadius: BorderRadius.circular(5)
                        ),
                        child: Center(child: Text("Previous years", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),)),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (value){
                  setState(() {
                    pageIndex = value;
                  });
                },
                children: [
                  //chapters
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    width: double.infinity,
                    child: StreamBuilder<APIResponse<List<String>>>(
                      stream: SubjectServices.getChapters(widget.arguments.subject.subjectId),
                      builder: (context, snapshot) {
                        APIResponse<List<String>> apiResponse = snapshot.data;

                        if(!snapshot.hasError && apiResponse != null && apiResponse.data!=null){
                          List<String> chapters = apiResponse.data;

                          return ListView.separated(
                            padding: EdgeInsets.only(top:10),
                            separatorBuilder: (context,index)=>SizedBox(height: 7,),
                            itemCount: chapters.length,
                            itemBuilder: (context,index){
                              return QuestionBankChapterCard(
                                subject: widget.arguments.subject,
                                chapterName: chapters[index],
                                onTap: (){
                                  if(questionType == "MCQ"){
                                    Navigator.of(context).pushNamed(MCQQuestionsPage.routeName,arguments: QuestionBankArguments(subject: widget.arguments.subject, level: widget.arguments.level,chapter: (index+1)));
                                  }else{
                                    Navigator.of(context).pushNamed(WrittenQuestionsPage.routeName,arguments: QuestionBankArguments(subject: widget.arguments.subject, level: widget.arguments.level,chapter: (index+1)));
                                  }
                                },
                                themeProvider: themeProvider,
                              );
                            },
                          );
                        }else{
                          return SizedBox();
                        }
                      }
                    ),
                  ),
                  
                  //previous years
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: SingleChildScrollView(
                      child: StreamBuilder<APIResponse<List<PreviousYear>>>(
                        stream: QuestionBankServices.getPreviousYears(widget.arguments.level),
                        builder: (context, snapshot) {

                          APIResponse<List<PreviousYear>> apiResponse = snapshot.data;

                          if(!snapshot.hasError && apiResponse != null){

                            List<PreviousYear> previousYears = apiResponse.data;

                            if(previousYears != null){
                              List<String> boards = previousYears.map((previousYear) => previousYear.board).toList().toSet().toList();

                              return Container(
                                child: Column(
                                  children: boards.map((board){

                                    List<PreviousYear> boardPreviousYears = previousYears.where((previousYear) => previousYear.board == board).toList();
                                    List<PreviousYear> boardPreviousYearsReversed = List.from(boardPreviousYears.reversed);

                                    return Container(
                                      padding: EdgeInsets.symmetric(vertical: 10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(board, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),),
                                          Container(
                                            height: 120,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: boardPreviousYearsReversed.length,
                                              itemBuilder: (context,index){
                                                return InkWell(
                                                  onTap: (){
                                                    if(questionType == "MCQ"){
                                                      Navigator.of(context).pushNamed(MCQQuestionsPage.routeName,arguments: QuestionBankArguments(subject: widget.arguments.subject, level: widget.arguments.level,previousYear: boardPreviousYearsReversed[index]));
                                                    }else{
                                                      Navigator.of(context).pushNamed(WrittenQuestionsPage.routeName,arguments: QuestionBankArguments(subject: widget.arguments.subject, level: widget.arguments.level,previousYear: boardPreviousYearsReversed[index]));
                                                    }
                                                  },
                                                  child: Container(
                                                    margin: EdgeInsets.all(5),
                                                    height: 120,
                                                    width: 120,
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey.withOpacity(.4),
                                                      borderRadius: BorderRadius.circular(10),
                                                      gradient: AppGradient.getColorGradient(widget.arguments.subject.name),
                                                    ),
                                                    child: Center(
                                                      child: Column(
                                                        mainAxisSize: MainAxisSize.min,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          SvgPicture.asset(AppSvg.getPath("previous-year"),height: 40,fit: BoxFit.fitHeight,color: themeProvider.isLightTheme? AppColor.getColor(widget.arguments.subject.name):AppColor.getColorLight(widget.arguments.subject.name),),
                                                          SizedBox(height: 3,),
                                                          Text("${boardPreviousYearsReversed[index].year}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              );
                            }
                          }

                          return SizedBox();

                        }
                      ),
                    ),
                  ),
                ],
              )
            )
          ],
        ),
      ),
    );
  }
}