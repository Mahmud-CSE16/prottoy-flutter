import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/leaderboard_user_info.dart';
import 'package:prottoy/common/components/result_empty_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';

class OverAllTab extends StatefulWidget {
  @override
  _OverAllTabState createState() => _OverAllTabState();
}

class _OverAllTabState extends State<OverAllTab> with AutomaticKeepAliveClientMixin {

  int limit = 10;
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
                    child: Image.asset(ScreenTopRightBG.getPath("leaderboard"),height: 65,)),
              ),
              Positioned(
                bottom: 0,
                right: 20,
                child:  SvgPicture.asset(AppSvg.getPath("leaderboard"),height: 70,),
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
                        //boxShadow: themeProvider.themeColor().wideShadow,
                      ),
                      child:CachedNetworkImage(imageUrl: CurrentUserProvider().getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,fit: BoxFit.fitHeight,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),
                    ),
                    SizedBox(width: 15,),
                    StreamBuilder(
                      stream: UserResultServices.getUserResult(),
                      builder: (context, snapshot) {
                        APIResponse<UserResult> apiResponse = snapshot.data;

                        if (!snapshot.hasError && apiResponse != null) {
                          UserResult userResult = apiResponse.data;

                          if (userResult != null) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height: 50,
                                  width: 135,
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        top: 12,
                                        left: 25,
                                        child: Center(
                                          child: Container(
                                            height: 27,
                                            width: 110,
                                            alignment: Alignment.center,
                                            padding: EdgeInsets.only(left: 20,right: 5),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(7),
                                                gradient: LinearGradient(
                                                    colors: [
                                                      AppColor.defaultColor,
                                                      AppColor.defaultColor.withOpacity(.7),
                                                    ]
                                                )
                                            ),
                                            child: FittedBox(child: Text("${userResult.points.toStringAsFixed(1)} pts",style: TextStyle(color: Colors.white,fontSize: 13),),),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(right: 7.0),
                                        child: Image.asset(BadgeIcon.getPath(getCurrentBadge(userResult.points).name),height: 50, fit: BoxFit.fitHeight,),
                                      ),
                                    ],
                                  ),
                                ),
                                if(userResult.rank!=0)Row(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.symmetric(horizontal: 10),
                                      width: 2,
                                      height: 20,
                                      color: themeProvider.themeColor().defaultColor,
                                    ),
                                    Text("Rank: ${userResult.rank}",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),),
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
            stream: UserResultServices.getUserResults(limit),
            builder: (context,snapshot){

              APIResponse<List<UserResult>> apiResponse = snapshot.data;

              if(!snapshot.hasError && apiResponse != null) {
                List<UserResult> userResults = apiResponse.data;

                if(userResults!=null){

                  return ListView.separated(
                    padding: EdgeInsets.only(top: 5,left: 15,right: 15),
                    separatorBuilder: (context,index)=>SizedBox(height: 16,),
                    itemCount: userResults.length,
                    itemBuilder: (context,index){

                      WidgetsBinding.instance.addPostFrameCallback((_){

                        if(limit<=userResults.length && index==(limit-1)){
                          if(mounted){
                            setState(() {
                              print(limit);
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
                            Expanded(child: OverAllLeaderBoardUserInfo(rank: index+1,userResult: userResults[index], themeProvider: themeProvider)),
                            Container(
                              height: 40,
                              width: 125,
                              child: Stack(
                                children: [
                                  Positioned(
                                    top: 9,
                                    left: 25,
                                    child: Center(
                                      child: Container(
                                        height: 24,
                                        width: 100,
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.only(left: 15,right: 5),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(7),
                                            gradient: LinearGradient(
                                                colors: [
                                                  AppColor.defaultColor,
                                                  AppColor.defaultColor.withOpacity(.7),
                                                ]
                                            )
                                        ),
                                        child: FittedBox(child: Text("${userResults[index].points.toStringAsFixed(1)} pts",style: TextStyle(color: Colors.white,fontSize: 13),),),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(right: 7.0),
                                    child: Image.asset(BadgeIcon.getPath(getCurrentBadge(userResults[index].points).name),height: 40, fit: BoxFit.fitHeight,),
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
    );
  }

  @override
  bool get wantKeepAlive => true;
}