import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/leaderboard_user_info.dart';
import 'package:prottoy/common/components/result_empty_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/live_exam_participant.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/services/live_exam_services.dart';
import 'package:provider/provider.dart';

class LiveExamLeaderBoardPage extends StatefulWidget {

  static const String routeName = "LiveExamLeaderBoardPage";

  final LiveExamResult liveExamResult;

  LiveExamLeaderBoardPage({@required this.liveExamResult});

  @override
  _LiveExamLeaderBoardPageState createState() => _LiveExamLeaderBoardPageState();
}

class _LiveExamLeaderBoardPageState extends State<LiveExamLeaderBoardPage> with AutomaticKeepAliveClientMixin {

  int limit = 10;
  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 120,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("liveExamLeaderboard"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 78,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LeftArrowWidget(
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 20,),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(widget.liveExamResult.title, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w500),),
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 10),
                                width: 2,
                                height: 17,
                                color: themeProvider.themeColor().defaultColor,
                              ),
                              Text("${widget.liveExamResult.subTitle}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13, fontWeight: FontWeight.w500),),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top:30.0),
                    child: Text("Live Exam", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.5), fontSize: 20, fontWeight: FontWeight.w500),),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 5,),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 13,vertical: 0),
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
                      child: Image.asset(ScreenTopRightBG.getPath("liveExamLeaderboard"),height: 55,)),
                ),
                Positioned(
                  bottom: 0,
                  right: 10,
                  child:  SvgPicture.asset(AppSvg.getPath("leaderboard"),height: 60,),
                ),
                Container(
                  height: 70,
                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 0),
                  child: Row(
                    children: [
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          //boxShadow: themeProvider.themeColor().smallShadow,
                        ),
                        child:CachedNetworkImage(imageUrl: CurrentUserProvider().getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,fit: BoxFit.fitHeight,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),
                      ),
                      SizedBox(width: 15,),
                      StreamBuilder(
                          stream: LiveExamServices.getLiveExamUserRank(widget.liveExamResult.id),
                          builder: (context, snapshot) {
                            APIResponse<LiveExamParticipant> apiResponse = snapshot.data;

                            if (!snapshot.hasError && apiResponse != null) {
                              LiveExamParticipant liveExamParticipant = apiResponse.data;

                              if (liveExamParticipant != null) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 115,
                                      child: Stack(
                                        children: [
                                          Positioned(
                                            top: 12,
                                            left: 20,
                                            child: Center(
                                              child: Container(
                                                height: 25,
                                                width: 95,
                                                alignment: Alignment.center,
                                                padding: EdgeInsets.only(left: 10,right: 5),
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(7),
                                                    gradient: LinearGradient(
                                                        colors: [
                                                          AppColor.defaultColor,
                                                          AppColor.defaultColor.withOpacity(.7),
                                                        ]
                                                    )
                                                ),
                                                child: FittedBox(child: Text("${liveExamParticipant.points.toStringAsFixed(2)} pts",style: TextStyle(color: Colors.white,fontSize: 13),),),
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child:SvgPicture.asset(AppSvg.getPath("trophy"),width: 33,),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if(liveExamParticipant.rank!=0)Row(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.symmetric(horizontal: 10),
                                          width: 2,
                                          height: 20,
                                          color: themeProvider.themeColor().defaultColor,
                                        ),
                                        Text("Rank: ${liveExamParticipant.rank}",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),),
                                      ],
                                    )
                                  ],
                                );
                              }else{
                                return ResultEmptyWidget(themeProvider: themeProvider);
                              }
                            }

                            return SizedBox();
                          }
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:15.0),
            child:  Text("Rank",style: TextStyle(fontSize: 18),),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: StreamBuilder(
              stream: LiveExamServices.getLiveExamParticipants(widget.liveExamResult.id,limit),
              builder: (context,snapshot){

                APIResponse<List<LiveExamParticipant>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<LiveExamParticipant> liveExamParticipants = apiResponse.data;

                  if(liveExamParticipants!=null){

                    return ListView.separated(
                      separatorBuilder:(context,index)=>SizedBox(height: 16,),
                      padding: EdgeInsets.only(top: 5,left: 15,right: 15),
                      itemCount: liveExamParticipants.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=liveExamParticipants.length && index==(limit-1)){
                            if(mounted){
                              setState(() {
                                limit+=10;
                              });
                            }
                          }

                        });

                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 13,vertical: 8),
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().cardColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: themeProvider.themeColor().smallShadow,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: LiveExamLeaderBoardUserInfo(rank: index+1,liveExamParticipant: liveExamParticipants[index], themeProvider: themeProvider)),
                              Container(
                                height: 50,
                                width: 115,
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 13,
                                      left: 20,
                                      child: Center(
                                        child: Container(
                                          height: 24,
                                          width: 95,
                                          alignment: Alignment.center,
                                          padding: EdgeInsets.only(left: 10,right: 5),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(7),
                                              gradient: LinearGradient(
                                                  colors: [
                                                    AppColor.defaultColor,
                                                    AppColor.defaultColor.withOpacity(.7),
                                                  ]
                                              )
                                          ),
                                          child: FittedBox(child: Text("${liveExamParticipants[index].points.toStringAsFixed(1)} pts",style: TextStyle(color: Colors.white,fontSize: 13),),),
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child:SvgPicture.asset(AppSvg.getPath("trophy"),width: 33,),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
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

  @override
  bool get wantKeepAlive => true;
}
