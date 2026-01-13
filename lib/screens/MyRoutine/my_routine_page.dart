import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/my_routine.dart';
import 'package:prottoy/screens/MyRoutine/components/make_routine_dialog.dart';
import 'package:prottoy/screens/MyRoutine/components/routine_widget.dart';
import 'package:prottoy/services/my_routine_services.dart';
import 'package:provider/provider.dart';

class MyRoutinePage extends StatefulWidget {
  static const String routeName = "MyRoutinePage";
  @override
  _MyRoutinePageState createState() => _MyRoutinePageState();
}

class _MyRoutinePageState extends State<MyRoutinePage> {

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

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
                  child: Image.asset(ScreenTopRightBG.getPath("myRoutine"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient("default"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("My Routine", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Expanded(
            child: Container(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: (){
                        showModal(
                          context: context,
                          builder: (context)=>MakeRoutineDialog(),
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal:15,vertical: 0),
                        decoration: BoxDecoration(
                          color: themeProvider.themeColor().cardColor,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: themeProvider.themeColor().wideShadow,
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              child:  ClipRRect(
                                borderRadius: BorderRadius.only(topRight: Radius.circular(10)),
                                child: Image.asset(ScreenTopRightBG.getPath("myRoutine"),height: 40,)),
                            ),
                            Container(
                              height: 100,
                              padding: EdgeInsets.symmetric(horizontal: 25,vertical: 15),
                              child: Row(
                                children: [
                                  SvgPicture.asset(AppSvg.getPath("make-routine"),height: 40,),
                                  SizedBox(width: 20,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Make a new routine",style: TextStyle(fontSize: 18),),
                                      SizedBox(height: 10,),
                                      Row(
                                        children: [
                                          Text("Get Started",style: TextStyle(color: themeProvider.themeColor().defaultColor),),
                                          SizedBox(width: 15,),
                                          RightArrowWidget(),
                                        ],
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 25,),
                    StreamBuilder(
                      stream: MyRoutineServices.getDailyRoutines(),
                      builder: (context,snapshot){
                        APIResponse<List<DailyRoutine>> apiResponse = snapshot.data;

                        if (!snapshot.hasError && apiResponse != null) {
                        List<DailyRoutine> dailyRoutines = apiResponse.data;

                          if (dailyRoutines != null) {
                            //sort
                            dailyRoutines.sort((DailyRoutine dailyRoutine1,DailyRoutine dailyRoutine2){
                              return dailyRoutine1.date.compareTo(dailyRoutine2.date);
                            });

                            List<Widget> dailyRoutineWidgets=[];

                            dailyRoutineWidgets.add(Padding(
                              padding: const EdgeInsets.symmetric(horizontal:15.0),
                              child: Text("Prepared Routine", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),),
                            ),);

                            for(int i=0;i<dailyRoutines.length;i++){
                              dailyRoutineWidgets.add(RoutineWidget(themeProvider: themeProvider,index: i,dailyRoutine: dailyRoutines[i],));
                            }

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: dailyRoutineWidgets,
                            );
                          }else{
                            return SizedBox();
                          }
                        }

                        return SizedBox();
                      },
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
