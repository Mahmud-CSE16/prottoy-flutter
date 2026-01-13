import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/leaderboard_user_info.dart';
import 'package:prottoy/common/components/result_empty_widget.dart';
import 'package:prottoy/common/components/unpaid_user_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/user_monthly.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/services/leaderboard_services.dart';
import 'package:provider/provider.dart';

class PreviousMonthTab extends StatefulWidget {

  final String pathMonthly;
  PreviousMonthTab({this.pathMonthly = "Monthly"});

  @override
  _PreviousMonthTabState createState() => _PreviousMonthTabState();
}

class _PreviousMonthTabState extends State<PreviousMonthTab> with AutomaticKeepAliveClientMixin {

  int limit=10;
  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 10,),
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
                    child: Image.asset(ScreenTopRightBG.getPath("leaderboard"),height: 55,)),
              ),
              Positioned(
                bottom: 0,
                right: 20,
                child:  SvgPicture.asset(AppSvg.getPath("leaderboard"),height: 50,),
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
                    if(isPremiumUser() && !isInTrail()) Expanded(
                      child: StreamBuilder(
                          stream: MonthlyServices.getUserMonthly(DateTime(DateTime.now().year,DateTime.now().month-1),monthlyPath: widget.pathMonthly),
                          builder: (context, snapshot) {
                            APIResponse<UserMonthly> apiResponse = snapshot.data;

                            if (!snapshot.hasError && apiResponse != null) {
                              UserMonthly userRank = apiResponse.data;

                              if (userRank != null) {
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
                                                child: FittedBox(child: Text("${userRank.points.toStringAsFixed(2)} pts",style: TextStyle(color: Colors.white,fontSize: 13),),),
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
                                    if(userRank.rank!=0)Row(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.symmetric(horizontal: 10),
                                          width: 2,
                                          height: 20,
                                          color: themeProvider.themeColor().defaultColor,
                                        ),
                                        Text("Rank: ${userRank.rank}",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),),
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
                    ),
                    if(!isPremiumUser() || isInTrail()) UnpaidUserWidget(themeProvider: themeProvider,),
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
            stream: MonthlyServices.getMonthlyRanks(DateTime(DateTime.now().year,DateTime.now().month-1),limit,monthlyPath: widget.pathMonthly),
            builder: (context,snapshot){

              APIResponse<List<UserMonthly>> apiResponse = snapshot.data;

              if(!snapshot.hasError && apiResponse != null) {
                List<UserMonthly> monthlyRanks = apiResponse.data;

                if(monthlyRanks!=null && monthlyRanks.isNotEmpty){

                  return ListView.separated(
                    padding: EdgeInsets.only(top: 5,left: 15,right: 15),
                    separatorBuilder: (context,index)=>SizedBox(height: 16,),
                    itemCount: monthlyRanks.length,
                    itemBuilder: (context,index){

                      WidgetsBinding.instance.addPostFrameCallback((_){

                        if(limit<=monthlyRanks.length && index==(limit-1)){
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
                            Expanded(child: MonthlyLeaderBoardUserInfo(rank: index+1,monthlyRank: monthlyRanks[index], themeProvider: themeProvider)),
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
                                        child: FittedBox(child: Text("${monthlyRanks[index].points.toStringAsFixed(1)} pts",style: TextStyle(color: Colors.white,fontSize: 13),),),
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
                  return Center(child: Text("No one participate"),);
                }

              }else{
                return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
              }
            },
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
