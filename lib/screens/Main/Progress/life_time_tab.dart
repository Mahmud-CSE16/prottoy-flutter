import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/donut_pie_chart.dart';
import 'package:prottoy/common/components/right_arrow_widget.dart';
import 'package:prottoy/common/components/static_widget.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_daily.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/screens/Exam/exam_page.dart';
import 'package:prottoy/services/daily_services.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';
import 'package:charts_flutter/src/text_element.dart' as text_element;
import 'package:charts_flutter/src/text_style.dart' as style;
import 'package:charts_flutter/flutter.dart' as charts;

class LifeTimeTab extends StatefulWidget {
  @override
  _LifeTimeTabState createState() => _LifeTimeTabState();
}

class _LifeTimeTabState extends State<LifeTimeTab> with AutomaticKeepAliveClientMixin {
  String times = "This Week";
  

  ThemeProvider themeProvider;

  int limit=7;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    return StreamBuilder(
      stream: UserResultServices.getUserResult(),
      builder: (context, snapshot){

        APIResponse<UserResult> apiResponse = snapshot.data;

        if(!snapshot.hasError && apiResponse != null) {
          UserResult userResult = apiResponse.data;

          if (userResult != null) {
            return SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.only(left:10.0,top: 10.0),
                      height: 220.0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Lifetime Progress",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 19,fontWeight: FontWeight.w500),),
                              Container(
                                padding: EdgeInsets.only(left: 10,right:4,top: 1,bottom: 3),
                                decoration: BoxDecoration(
                                    gradient: AppGradient
                                        .getColorGradient("default"),
                                    borderRadius: BorderRadius.circular(5)
                                ),
                                child: DropdownButton<String>(
                                  isDense: true,
                                  iconEnabledColor: AppColor.defaultColor,
                                  underline: SizedBox(),
                                  items: ["This Week","This Month", "Over All"].map((String value) {
                                    return DropdownMenuItem(
                                      child: Text(value, style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500),),
                                      value: value,
                                    );
                                  }).toList(),
                                  onChanged: (String value) {
                                    setState(() {
                                      times = value;
                                      if(times == "This Week"){
                                        limit =7;
                                      }else if(times=="This Month"){
                                        limit=30;
                                      }else{
                                        limit=100;
                                      }
                                    });
                                  },
                                  value: times,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5,),
                          Expanded(
                              child: StreamBuilder(
                                stream: DailyServices.getUserDailies(limit),
                                builder: (context,snapshot){

                                  APIResponse<List<UserDaily>> apiResponse = snapshot.data;

                                  if(!snapshot.hasError && apiResponse != null) {
                                    List<UserDaily> userDailies = apiResponse.data;

                                    if(userDailies!=null){
                                      return ScoreChart(userDailies);

                                    }else{
                                      return SizedBox();
                                    }

                                  }else{
                                    return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                                  }
                                },
                              )
                          ),
                          //ScoreChart(harshDrivingData)
                        ],
                      ),
                    ),
                    SizedBox(height: 20,),
                    if(userResult.correctAns!=null && userResult.wrongAns!=null && userResult.totalQuestion!=null && userResult.totalQuestion !=0) Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          height: 190,
                          width: 190,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: themeProvider.themeColor().cardColor,
                            boxShadow: themeProvider.themeColor().wideShadow,
                          ),
                          child: Stack(
                            children: [
                              DonutPieChart(themeProvider: themeProvider,correctAns: userResult.correctAns,wrongAns: userResult.wrongAns,totalQuestion: userResult.totalQuestion,),
                              Center(
                                child: Container(
                                  height: 55,
                                  width: 55,
                                  padding: EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: themeProvider.themeColor().cardColor,
                                    boxShadow: [BoxShadow(color: AppColor.defaultColor.withOpacity(.5),blurRadius: 5,offset: Offset(0,3))],
                                  ),
                                  child: FittedBox(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text("${userResult.points.toStringAsFixed(1)}"),
                                        Text("Points",style: TextStyle(fontSize: 8),)
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(CupertinoIcons.checkmark_alt_circle_fill,size: 23,color: Color(0xFF37C282),),
                                SizedBox(width: 5,),
                                Text("Correct: ${userResult.correctAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFF37C282),fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(CupertinoIcons.clear_circled_solid,size: 23,color: Color(0xFFF15858),),
                                SizedBox(width: 5,),
                                Text("Incorrect: ${userResult.wrongAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFFF15858),fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(CupertinoIcons.exclamationmark_circle_fill,size: 23,color: Color(0xFF0B80A8),),
                                SizedBox(width: 5,),
                                Text("Skipped: ${userResult.totalQuestion-userResult.correctAns-userResult.wrongAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFF0B80A8),fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: (){
                              DefaultDialogs(context: context).showDialog(text: "Your correct vs incorrect ratio. Remember, a better accuracy rate means a better understanding of the topic.",
                                  onSubmit: (){
                                    Navigator.of(context).pop();
                                  },
                                onSubmitText: "Okay"
                              );
                            },
                            child: StaticWidget(themeProvider: themeProvider, iconData: CupertinoIcons.checkmark_alt_circle_fill ,calculatedText: "${(userResult.correctAns+userResult.wrongAns == 0) ? 0:((userResult.correctAns/(userResult.correctAns+userResult.wrongAns))*100).toStringAsFixed(2)}%",staticName: "Accuracy rate",color: Color(0xFF289F68),)
                          ),
                        ),
                        SizedBox(width: 15,),
                        Expanded(
                          child: InkWell(
                              onTap: (){
                                DefaultDialogs(context: context).showDialog(text: "Total video you watched on learning with Prottoy. You clicked, you learned, and now it is time to excel yourself.",
                                    onSubmit: (){
                                        Navigator.of(context).pop();
                                    },
                                    onSubmitText: "Okay"
                                );
                              },
                            child: StaticWidget(themeProvider: themeProvider, iconData: Icons.video_collection_rounded ,calculatedText: userResult.watchedVideos != null?  userResult.watchedVideos.length : 0 ,staticName: "Watched Video",color: themeProvider.themeColor().defaultColor,)
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                              onTap: (){
                                DefaultDialogs(context: context).showDialog(text: "Total time you spent on learning with Prottoy. You clicked, you learned, and now it is time to excel yourself.",
                                    onSubmit: (){
                                        Navigator.of(context).pop();
                                    },
                                    onSubmitText: "Okay"
                                );
                              },
                            child: StaticWidget(themeProvider: themeProvider, iconData: CupertinoIcons.time_solid ,calculatedText: secondToString(userResult.timeSpent),staticName: "Time spent",color: Color(0xFF4E33AA),)
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30,),
                    InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(ExamPage.routeName,arguments: "HSC");
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 0),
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
                                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 45,)),
                            ),
                            Container(
                              height: 80,
                              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: AppGradient.getColorGradient("default"),
                                      boxShadow: themeProvider.themeColor().wideShadow,
                                    ),
                                    child:  SvgPicture.asset(HomeFeatureIcon.getPath("testYourself"),color: Colors.white,height: 25,),
                                  ),
                                  SizedBox(width: 10,),
                                  Row(
                                    children: [
                                      Text("Start taking tests to\nimprove your performance",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                      SizedBox(width: 15,),
                                      RightArrowWidget(
                                        size: 30,
                                        gradient: AppGradient.getColorGradient("default"),),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 80,),
                  ],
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
                    Text("No data available",style: TextStyle(fontSize: 16),),
                    SizedBox(height: 150,),
                  ],
                )
            );
          }
        }

        return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}







///Score class
class ScoreModel {
  final double value;
  final DateTime day;

  ScoreModel(this.value,this.day);
}

// ignore: must_be_immutable
class ScoreChart extends StatelessWidget {
  final List<UserDaily> userDailies;
  final bool animate;

  ScoreChart(this.userDailies, {this.animate});

  List<charts.TickSpec<DateTime>> dateTimes=[];


  double highestPoint = 10;
  double gap = 2.5;
  List<ScoreModel> data = [];
  
  ///get Harsh Driveing Data
  _createData(){

    data.addAll(userDailies.map((daily){
      if(daily.points>highestPoint){
        highestPoint = daily.points;
      }
      return ScoreModel(daily.points, daily.date);
    }).toList());
  }


  @override
  Widget build(BuildContext context) {
    var seriesList = _createSeriesList(data);

    _createData();

    gap = (highestPoint/6).round().toDouble();
    
    for(int i = 0; i<data.length;i++){
      dateTimes.add(charts.TickSpec<DateTime>(data[i].day));
    }


    return charts.TimeSeriesChart(
      seriesList,
      animate: animate,

      defaultRenderer: new charts.LineRendererConfig(includePoints: true,includeArea: true, stacked: true),

      behaviors: [
        charts.LinePointHighlighter(
            symbolRenderer: CustomCircleSymbolRenderer()
        )
      ],
      selectionModels: [
        charts.SelectionModelConfig(
            changedListener: (charts.SelectionModel model) {
              //print('clicked');
              if(model.hasDatumSelection){
                //print(model.selectedSeries[0].measureFn(model.selectedDatum[0].index));
                Clicked.value = model.selectedSeries[0].measureFn(model.selectedDatum[0].index).toString();
                // setState(() {
                //   clickedValue = model.selectedSeries[0].measureFn(model.selectedDatum[0].index);
                // });
              }
            }
        )
      ],

      domainAxis: charts.DateTimeAxisSpec(
        renderSpec: charts.SmallTickRendererSpec(
          minimumPaddingBetweenLabelsPx: 0,
          labelStyle: charts.TextStyleSpec(
            fontSize: 10,
            color: charts.ColorUtil.fromDartColor(Colors.grey)
          ),
          lineStyle: charts.LineStyleSpec(color: charts.ColorUtil.fromDartColor(Colors.black12)),
        ),

        tickFormatterSpec: charts.AutoDateTimeTickFormatterSpec(
          day: charts.TimeFormatterSpec(
            format: 'MMM dd',
            transitionFormat: 'MMM dd',
          ),
        ),
      ),

      /// Assign a custom style for the measure axis.
      primaryMeasureAxis: new charts.NumericAxisSpec(
          tickProviderSpec: new charts.StaticNumericTickProviderSpec(
            <charts.TickSpec<num>>[
              charts.TickSpec<num>(0),
              charts.TickSpec<num>(1*gap),
              charts.TickSpec<num>(2*gap),
              charts.TickSpec<num>(3*gap),
              charts.TickSpec<num>(4*gap),
              charts.TickSpec<num>(5*gap),
              charts.TickSpec<num>(6*gap),
              charts.TickSpec<num>((7*gap).round()),
            ],
          ),
          renderSpec: new charts.GridlineRendererSpec(
            // Tick and Label styling here.
            labelStyle: new charts.TextStyleSpec(
              fontSize: 10,
              color: charts.ColorUtil.fromDartColor(Colors.grey)// size in Pts.
              // color: charts.MaterialPalette.black
            ),

            // Change the line colors to match text color.
            lineStyle: new charts.LineStyleSpec(
                color: charts.ColorUtil.fromDartColor(Colors.black12),
                thickness: 1),
          )
      ),
    );

  }

  /// Create one series with sample hard coded data.
  static List<charts.Series<ScoreModel, DateTime>> _createSeriesList(List<ScoreModel> data) {

    return [
      new charts.Series<ScoreModel, DateTime>(
        id: 'ScoreModel',
        colorFn: (_, __) => charts.ColorUtil.fromDartColor(Color(0xFF34D87B)),
        areaColorFn: (_, __) => charts.ColorUtil.fromDartColor(Color(0xFF34D87B).withOpacity(.2)),
        domainFn: (ScoreModel data, _) => data.day,
        measureFn: (ScoreModel data, _) => data.value,
        data: data,
      )
    ];
  }
}


class CustomCircleSymbolRenderer extends charts.CircleSymbolRenderer {

  @override
  void paint(charts.ChartCanvas canvas, Rectangle<num> bounds, {List<int> dashPattern, charts.Color fillColor,charts.FillPatternType fillPattern, charts.Color strokeColor, double strokeWidthPx}) {
    super.paint(canvas, bounds, dashPattern: dashPattern, fillColor: fillColor, strokeColor: strokeColor, strokeWidthPx: strokeWidthPx);
    canvas.drawRect(
        Rectangle(bounds.left - 5, bounds.top - 30, bounds.width + 10, bounds.height + 10),
        fill: charts.Color.transparent
    );
    var textStyle = style.TextStyle();
    textStyle.color = charts.Color.black;
    textStyle.fontSize = 11;


    //print('clicked');
    print("clicked value: "+Clicked.value);

    canvas.drawText(
        text_element.TextElement(Clicked.value, style: textStyle),
        (bounds.left).round()-5,
        (bounds.top - 28).round()
    );
  }
}

class Clicked{
  static String value;
}

