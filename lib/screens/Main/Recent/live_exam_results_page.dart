import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/live_exam_result_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class LiveExamResultsPage extends StatefulWidget {
  static const String routeName = "live_exam_results_page";
  @override
  _LiveExamResultsPageState createState() => _LiveExamResultsPageState();
}

class _LiveExamResultsPageState extends State<LiveExamResultsPage> {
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
          Expanded(
            child: StreamBuilder(
              stream: LiveExamServices.getLiveExamResults(limit),
              builder: (context,snapshot){

                APIResponse<List<LiveExamResult>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<LiveExamResult> liveExamResults = apiResponse.data;

                  if(liveExamResults!=null){

                    return ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                      itemCount: liveExamResults.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=liveExamResults.length && index==(limit-1)){
                            if(mounted){
                              setState(() {
                                print(limit);
                                limit+=10;
                              });
                            }
                          }

                        });

                        return LiveExamResultWidget(themeProvider: themeProvider, liveExamResult: liveExamResults[index]);
                      },
                    );

                  }else{
                    return Center(child: Text("No Data Available"),);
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

