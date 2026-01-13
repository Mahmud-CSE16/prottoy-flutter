import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/delete_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/my_routine.dart';
import 'package:prottoy/screens/MyRoutine/components/edit_routine_dialog.dart';
import 'package:prottoy/screens/MyRoutine/components/make_routine_dialog.dart';
import 'package:prottoy/services/my_routine_services.dart';

// ignore: must_be_immutable
class RoutineWidget extends StatefulWidget {
  RoutineWidget({
    Key key,
    @required this.themeProvider,
    @required this.index,
    @required this.dailyRoutine,
  }) : super(key: key);

  ThemeProvider themeProvider;
  int index;
  DailyRoutine dailyRoutine;

  @override
  _RoutineWidgetState createState() => _RoutineWidgetState();
}

class _RoutineWidgetState extends State<RoutineWidget> {

  bool isMore=false;

  List<Widget> routineWidgets;
  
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

    routineWidgets = <Widget>[];

    widget.dailyRoutine.myRoutines.sort((MyRoutine myRoutine1,MyRoutine myRoutine2){
      return myRoutine1.startAt.compareTo(myRoutine2.startAt);
    });

    for(int i=0;i<widget.dailyRoutine.myRoutines.length;i++){

      routineWidgets.add(
          MyRoutineItem(
            index: i,
            myRoutine: widget.dailyRoutine.myRoutines[i],
            onCancel: (){

              DeleteDialogs(context: context).showDialog(
                text: 'Do you want to delete  "${widget.dailyRoutine.myRoutines[i].subject}" routine.',
                onDelete: (){
                  MyRoutineServices.deleteRoutine(widget.dailyRoutine.myRoutines[i]);
                  Navigator.of(context).pop();
                }
              );
            },
            onDelete: (){
              showModal(
                context: context,
                builder: (context)=>EditRoutineDialog(myRoutine: widget.dailyRoutine.myRoutines[i]),
              );
            },
          )
      );
    }

    return Column(
      children: [
        Container(
          height: 50,
          margin: EdgeInsets.only(left:15,right: 15,top: 15),
          padding: EdgeInsets.symmetric(horizontal: 15,),
          decoration: BoxDecoration(
            color: widget.themeProvider.themeColor().cardColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: widget.themeProvider.themeColor().smallShadow,
          ),
          child: InkWell(
            onTap: (){
              setState(() {
                isMore = !isMore;
              });
            },
            child: Row(
              children: [
                Expanded(child: Text(DateFormat("dd MMM, yyyy").format(widget.dailyRoutine.date),style: TextStyle(fontWeight: FontWeight.w500),)),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 30, child: DefaultButton(
                      onPressed: (){
                        DeleteDialogs(context: context).showDialog(
                            text: 'Do you complete  your(${DateFormat("dd MMM, yyyy").format(widget.dailyRoutine.date)}) routine.',
                            onDeleteText: "Complete",
                            onDelete: (){
                              MyRoutineServices.deleteDailyRoutine(widget.dailyRoutine).then((value){
                                if(value){
                                  Navigator.of(context).pop();
                                }
                              });
                              Navigator.of(context).pop();
                            }
                        );
                      },
                      buttonText: "Complete",
                      linearGradient: AppGradient.getColorGradient("default"),
                    )),
                    SizedBox(width: 15,),
                    InkWell(
                      onTap: (){
                        showModal(
                          context: context,
                          builder: (context)=> MakeRoutineDialog(date: widget.dailyRoutine.date,),
                        );
                      },
                      child: SvgPicture.asset(AppSvg.getPath("add"),height:25,)
                    ),
                    SizedBox(width: 15,),
                    SvgPicture.asset(isMore?AppSvg.getPath("arrow-up"):AppSvg.getPath("arrow-down"),height: 13,),
                  ],
                ),
              ],
            ),
          ),
        ),
        if(isMore)Container(
          margin: EdgeInsets.symmetric(horizontal:15,vertical: 0),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 7,vertical: 3),
                color: AppColor.green.withOpacity(.1),
                child: Row(
                  children: [
                    Expanded(flex: 2,child: Text("Time",style: TextStyle(fontSize: 12),)),
                    Expanded(
                        flex: 3,
                        child: Text("Subject",style: TextStyle(fontSize: 12),)),
                    Expanded(
                        flex: 5,
                        child: Text("Chapter",style: TextStyle(fontSize: 12),)),
                    Expanded(flex: 2,child: Text("No. of videos",style: TextStyle(fontSize: 12),)),
                    Expanded(flex: 3,child: SizedBox()),
                  ],
                ),
              ),
              Column(
                children: routineWidgets,
              ),
            ],
          ),
        )
      ],
    );
  }
}

class MyRoutineItem extends StatelessWidget {
  const MyRoutineItem({
    Key key,
    @required this.index,
    @required this.myRoutine,
    @required this.onCancel,
    @required this.onDelete,
  }) : super(key: key);

  final int index;
  final MyRoutine myRoutine;
  final Function onCancel;
  final Function onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7,vertical: 5),
      color: index%2==0? AppColor.red.withOpacity(.1):AppColor.blue.withOpacity(.1),
      child: Row(
        children: [
          Expanded(flex: 2,child: Text("${DateFormat.jm().format(myRoutine.startAt)}\n-${DateFormat.jm().format(myRoutine.endAt)}",style: TextStyle(fontSize: 8),)),
          SizedBox(width: 2,),
          Expanded(
              flex: 3,
              child: Text(myRoutine.subject,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(fontSize: 10),)),
          Expanded(
              flex: 5,
              child: Text("${myRoutine.chapterNumber}. ${myRoutine.chapterName}",maxLines: 2,overflow: TextOverflow.ellipsis,style: TextStyle(fontSize: 10),)),
          Expanded(flex: 2,child: Center(child: Text("${myRoutine.noOfVideos}",style: TextStyle(fontSize: 12),))),
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                EditWidget(onTap: onDelete,size: 23,),
                SizedBox(width: 5,),
                CancelWidget(
                  onTap: onCancel,
                  size: 23,
                  gradient:AppGradient.getColorGradient("red"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
