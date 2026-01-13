import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/practice_exam_result_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class PracticeExamResultsPage extends StatefulWidget {
  static const String routeName = "practice_exam_results_page";
  @override
  _PracticeExamResultsPageState createState() => _PracticeExamResultsPageState();
}

class _PracticeExamResultsPageState extends State<PracticeExamResultsPage> {
  ThemeProvider themeProvider;

  int limit = 10;

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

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
                  child: Image.asset(ScreenTopRightBG.getPath("exam"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient("exam"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Live Exam Results", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Expanded(
            child: StreamBuilder(
              stream: PracticeExamServices.getPracticeExamResults(limit),
              builder: (context,snapshot){

                APIResponse<List<PracticeExamResult>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<PracticeExamResult> practiceExamResults = apiResponse.data;

                  if(practiceExamResults!=null){

                    return ListView.builder(
                      padding: EdgeInsets.only(top: 5,left: 15,right: 15),
                      itemCount: practiceExamResults.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=practiceExamResults.length && index==(limit-1)){
                            if(mounted){
                              setState(() {
                                print(limit);
                                limit+=10;
                              });
                            }
                          }

                        });

                        return PracticeExamResultWidget(themeProvider: themeProvider, practiceExamResult: practiceExamResults[index]);
                      },
                    );

                  }else{
                    return SizedBox();
                  }

                }else{
                  return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

