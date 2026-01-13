import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Exam/challenge/challenge_page.dart';
import 'package:prottoy/screens/Exam/exam_bloc/exam_bloc.dart';
import 'package:provider/provider.dart';

import 'practice/practice_exam_page.dart';

class ExamChaptersPage extends StatefulWidget {
  static const String routeName = "ExamChaptersPage";

  final SubjectCourse subject;
  ExamChaptersPage({@required this.subject});

  @override
  _ExamChaptersPageState createState() => _ExamChaptersPageState();
}

class _ExamChaptersPageState extends State<ExamChaptersPage> {

  ThemeProvider themeProvider;
  Level selectedLevel;

  //selectedChapters set
  Set<int> selectedChapters = {};

  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();



  void _blocListener(BuildContext context,ExamState state){
    print(state);
    if(state is ExamErrorState){
      showInSnackBar(context, state.errorMessage, (){
        BlocProvider.of<ExamBloc>(context).add(ExamChaptersLoadEvent(subject: widget.subject));
      }, durationInSeconds: 60);
    }
  }


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //chapters load
    BlocProvider.of<ExamBloc>(context).add(ExamChaptersLoadEvent(subject: widget.subject));
    //levels load
    BlocProvider.of<ExamBloc>(context).add(ExamLevelsLoadEvent());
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
                            Text(widget.subject.name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                width: double.infinity,
                child: BlocListener<ExamBloc,ExamState>(
                  listener: _blocListener,
                  child: Column(
                    children: [
                      SizedBox(height: 20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Select Chapters", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w500),),
                          BlocBuilder<ExamBloc,ExamState>(
                            buildWhen: (previous, current) => current is ExamLevelsLoadedState,
                            builder: (context,state){
                              if(state is ExamLevelsLoadedState) {


                                switch(widget.subject.subjectId){
                                  case "MT01":
                                  case "MT02":{
                                    state.levels.removeWhere((level) => level.name == "Medical" || level.name == "SSC");

                                    if(selectedLevel == null){
                                      selectedLevel = state.levels.where((level) => level.name == "HSC").first;
                                    }
                                    break;
                                  }
                                  case "GK": {
                                    state.levels.removeWhere((level) => level.name == "Engineering" || level.name == "HSC");

                                    if(selectedLevel == null){
                                      selectedLevel = state.levels.where((level) => level.name == "Medical").first;
                                    }
                                    break;
                                  }
                                  case "BIO01":
                                  case "BIO02":{
                                    state.levels.removeWhere((level) => level.name == "Engineering" || level.name == "SSC");

                                    if(selectedLevel == null){
                                      selectedLevel = state.levels.where((level) => level.name == "HSC").first;
                                    }
                                    break;
                                  }
                                  case "ICT":{
                                    state.levels.removeWhere((level) => level.name == "Engineering" || level.name == "Varsity" || level.name == "Medical" || level.name == "SSC");

                                    if(selectedLevel == null){
                                      selectedLevel = state.levels.where((level) => level.name == "HSC").first;
                                    }
                                    break;
                                  }
                                  case "SSC-G-MT":
                                  case "SSC-H-MT":
                                  case "SSC-PH":
                                  case "SSC-CH":
                                  case "SSC-BIO":
                                  case "SSC-ENG":{
                                    state.levels.removeWhere((level) => level.name == "Engineering" || level.name == "Varsity" || level.name == "Medical" || level.name == "HSC");

                                    if(selectedLevel == null){
                                      selectedLevel = state.levels.where((level) => level.name == "SSC").first;
                                    }
                                    break;
                                  }
                                  default:{
                                    state.levels.removeWhere((level) => level.name == "SSC");
                                    if(selectedLevel == null){
                                      selectedLevel = state.levels.where((level) => level.name == "HSC").first;
                                    }
                                  }
                                }

                                return Container(
                                  padding: EdgeInsets.only(
                                      left: 10,right:4,top: 1,bottom: 3),
                                  decoration: BoxDecoration(
                                      gradient: AppGradient
                                          .getColorGradient(widget.subject.name),
                                      borderRadius: BorderRadius.circular(5)
                                  ),
                                  child: DropdownButton<Level>(
                                    isDense: true,
                                    iconEnabledColor: AppColor.defaultColor,
                                    underline: SizedBox(),
                                    items: state.levels.map((Level value) {
                                      return DropdownMenuItem(
                                        child: Text(value.name, style: TextStyle(
                                            color: themeProvider
                                                .themeColor()
                                                .textColor,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500),),
                                        value: value,
                                      );
                                    }).toList(),
                                    onChanged: (Level value) {
                                      setState(() {
                                        selectedLevel = value;
                                        print(selectedLevel);
                                      });
                                    },
                                    value: selectedLevel,
                                  ),
                                );
                              }else{
                                return SizedBox();
                              }
                            },
                          ),
                        ],
                      ),
                      SizedBox(height:5.0,),
                      Expanded(
                        child: BlocBuilder<ExamBloc,ExamState>(
                          buildWhen:  (previous, current) => current is ExamChaptersLoadedState || current is ExamChaptersLoadingState,
                          builder: (context,state){
                            if(state is ExamChaptersLoadedState){

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: ListView.separated(
                                      padding: EdgeInsets.only(top:10),
                                      separatorBuilder: (context,index)=>SizedBox(height: 7,),
                                      itemCount: state.chapters.length,
                                      itemBuilder: (context,index){
                                        return ExamChapterCard(
                                          subject: widget.subject,
                                          chapterName: state.chapters[index],
                                          onTap: (){
                                            setState(() {
                                              if(!selectedChapters.contains(index+1)){
                                                selectedChapters.add(index+1);
                                              }else{
                                                selectedChapters.remove(index+1);
                                              }
                                            });
                                          },
                                          isSelected: selectedChapters.contains(index+1),
                                          themeProvider: themeProvider,
                                        );
                                      },
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical:8.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: InkWell(
                                            onTap: (){
                                              if(selectedChapters.isEmpty){
                                                showInSnackBar(context,"Please select chapters",null,durationInSeconds: 1);
                                              }else{
                                                isInternetConnected().then((value){
                                                  if(value){
                                                    Navigator.of(context).pushNamed(PracticeExamPage.routeName,arguments: ExamArguments(subject: widget.subject, selectedChapters: selectedChapters,level: selectedLevel));
                                                  }else{
                                                    showInSnackBar(context,"No Internet Connected",(){},durationInSeconds: 1);
                                                  }
                                                });
                                              }
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                                              decoration: BoxDecoration(
                                                  gradient: AppGradient.getColorGradient(widget.subject.name),
                                                  borderRadius: BorderRadius.circular(5)
                                              ),
                                              child: Center(child: Text("Take a test", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),)),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10,),
                                        Expanded(
                                          child: InkWell(
                                            onTap: (){
                                              if(selectedChapters.isEmpty){
                                                showInSnackBar(context,"Please select chapters",null,durationInSeconds: 1);
                                              }else{
                                                isInternetConnected().then((value){
                                                  if(value){
                                                    Navigator.of(context).pushNamed(ChallengePage.routeName,arguments: ExamArguments(subject: widget.subject, selectedChapters: selectedChapters,level: selectedLevel));
                                                  }else{
                                                    showInSnackBar(context,"No Internet Connected",(){},durationInSeconds: 1);
                                                  }
                                                });
                                              }
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                                              decoration: BoxDecoration(
                                                  gradient: AppGradient.getColorGradient(widget.subject.name),
                                                  borderRadius: BorderRadius.circular(5)
                                              ),
                                              child: Center(child: Text("Challenge a friend", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),)),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  )

                                ],
                              );
                            }else{
                              return Center(
                                  child: SpinKitCircle(
                                    color: Colors.black,
                                    size: 50,
                                  ));
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}