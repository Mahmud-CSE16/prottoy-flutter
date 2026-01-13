import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/live_exam_participant.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_monthly.dart';
import 'package:prottoy/models/user.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/screens/PublicProfile/public_profile_page.dart';
import 'package:prottoy/services/services.dart';
import 'package:shimmer/shimmer.dart';


//monthly user info
class MonthlyLeaderBoardUserInfo extends StatelessWidget {
  const MonthlyLeaderBoardUserInfo({
    Key key,
    @required this.rank,
    @required this.monthlyRank,
    @required this.themeProvider,
  }) : super(key: key);

  final int rank;
  final UserMonthly monthlyRank;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: UserServices.getUser(monthlyRank.uid),
      builder: (context,snapshot){
        APIResponse<AppUser> apiResponse = snapshot.data;

        if(!snapshot.hasError && apiResponse != null) {
          AppUser _user = apiResponse.data;

          if( _user!= null) {
            return InkWell(
              onTap: (){
                Navigator.of(context).pushNamed(PublicProfilePage.routeName,arguments: _user);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 5,right: 5),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          //boxShadow: themeProvider.themeColor().smallShadow,
                        ),
                        child:CachedNetworkImage(imageUrl: _user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,width: 45,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          height: 22,
                          width: 22,
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppGradient.getColorGradient("default"),
                          ),
                          child: FittedBox(child: Text("$rank",style: TextStyle(color: Colors.white),)),
                        ),
                      )
                    ],
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_user.name,softWrap: true,maxLines: 1,overflow: TextOverflow.clip,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        if(_user.level !=null || _user.district!=null) Row(
                          children: [
                            if(_user.level!=null) Text(_user.level, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 13, fontWeight: FontWeight.w400),),

                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 5),
                              width: 1.5,
                              height: 13,
                              color:themeProvider.themeColor().defaultColor,
                            ),

                            if(_user.district!=null) Expanded(child: Text(_user.district, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 13, fontWeight: FontWeight.w400),)),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }else{
            return Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5,right: 5),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        //boxShadow: themeProvider.themeColor().smallShadow,
                      ),
                      child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 40,fit: BoxFit.fitHeight,)),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 22,
                        width: 22,
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradient.getColorGradient("default"),
                        ),
                        child: FittedBox(child: Text("$rank")),
                      ),
                    )
                  ],
                ),
                SizedBox(width: 10,),
                Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
              ],
            );
          }
        }else{
          return Shimmer.fromColors(
            baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
            highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5,right: 5),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        //boxShadow: themeProvider.themeColor().smallShadow,
                      ),
                      child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 40,fit: BoxFit.fitHeight,)),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 22,
                        width: 22,
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradient.getColorGradient("default"),
                        ),
                        child: FittedBox(child: Text("$rank")),
                      ),
                    )
                  ],
                ),
                SizedBox(width: 10,),
                Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
              ],
            ),
          );
        }
      },
    );
  }
}


//over all user inf
class OverAllLeaderBoardUserInfo extends StatelessWidget {
  const OverAllLeaderBoardUserInfo({
    Key key,
    @required this.rank,
    @required this.userResult,
    @required this.themeProvider,
  }) : super(key: key);

  final int rank;
  final UserResult userResult;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: UserServices.getUser(userResult.uid),
      builder: (context,snapshot){
        APIResponse<AppUser> apiResponse = snapshot.data;

        if(!snapshot.hasError && apiResponse != null) {
          AppUser _user = apiResponse.data;

          if( _user!= null) {
            return InkWell(
              onTap: (){
                Navigator.of(context).pushNamed(PublicProfilePage.routeName,arguments: _user);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 5,right: 5),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          //boxShadow: themeProvider.themeColor().smallShadow,
                        ),
                        child:CachedNetworkImage(imageUrl: _user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,width: 45,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          height: 22,
                          width: 22,
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppGradient.getColorGradient("default"),
                          ),
                          child: FittedBox(child: Text("$rank",style: TextStyle(color: Colors.white),)),
                        ),
                      )
                    ],
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_user.name,softWrap: true,maxLines: 1,overflow: TextOverflow.clip,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        if(_user.level !=null || _user.district!=null) Row(
                          children: [
                            if(_user.level!=null) Text(_user.level, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 13, fontWeight: FontWeight.w400),),

                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 5),
                              width: 1.5,
                              height: 13,
                              color:themeProvider.themeColor().defaultColor,
                            ),

                            if(_user.district!=null) Expanded(child: Text(_user.district, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 13, fontWeight: FontWeight.w400),)),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }else{
            return Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5,right: 5),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        //boxShadow: themeProvider.themeColor().smallShadow,
                      ),
                      child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 40,fit: BoxFit.fitHeight,)),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 22,
                        width: 22,
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradient.getColorGradient("default"),
                        ),
                        child: FittedBox(child: Text("$rank")),
                      ),
                    )
                  ],
                ),
                SizedBox(width: 10,),
                Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
              ],
            );
          }
        }else{
          return Shimmer.fromColors(
            baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
            highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5,right: 5),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        //boxShadow: themeProvider.themeColor().smallShadow,
                      ),
                      child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 40,fit: BoxFit.fitHeight,)),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 22,
                        width: 22,
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradient.getColorGradient("default"),
                        ),
                        child: FittedBox(child: Text("$rank")),
                      ),
                    )
                  ],
                ),
                SizedBox(width: 10,),
                Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
              ],
            ),
          );
        }
      },
    );
  }
}


//live Exam user inf
class LiveExamLeaderBoardUserInfo extends StatelessWidget {
  const LiveExamLeaderBoardUserInfo({
    Key key,
    @required this.rank,
    @required this.liveExamParticipant,
    @required this.themeProvider,
  }) : super(key: key);

  final int rank;
  final LiveExamParticipant liveExamParticipant;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: UserServices.getUser(liveExamParticipant.uid),
      builder: (context,snapshot){
        APIResponse<AppUser> apiResponse = snapshot.data;

        if(!snapshot.hasError && apiResponse != null) {
          AppUser _user = apiResponse.data;

          if( _user!= null) {
            return InkWell(
              onTap: (){
                Navigator.of(context).pushNamed(PublicProfilePage.routeName,arguments: _user);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 5,right: 5),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          //boxShadow: themeProvider.themeColor().smallShadow,
                        ),
                        child:CachedNetworkImage(imageUrl: _user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,width: 45,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          height: 22,
                          width: 22,
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppGradient.getColorGradient("default"),
                          ),
                          child: FittedBox(child: Text("$rank",style: TextStyle(color: Colors.white),)),
                        ),
                      )
                    ],
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_user.name,softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        if(_user.level !=null || _user.district!=null) Row(
                          children: [
                            if(_user.level!=null) Text(_user.level, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 13, fontWeight: FontWeight.w400),),

                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 5),
                              width: 1.5,
                              height: 13,
                              color:themeProvider.themeColor().defaultColor,
                            ),

                            if(_user.district!=null) Expanded(child: Text(_user.district, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 13, fontWeight: FontWeight.w400),)),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }else{
            return Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5,right: 5),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        //boxShadow: themeProvider.themeColor().smallShadow,
                      ),
                      child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 40,fit: BoxFit.fitHeight,)),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 22,
                        width: 22,
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradient.getColorGradient("default"),
                        ),
                        child: FittedBox(child: Text("$rank")),
                      ),
                    )
                  ],
                ),
                SizedBox(width: 10,),
                Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
              ],
            );
          }
        }else{
          return Shimmer.fromColors(
            baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
            highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5,right: 5),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        //boxShadow: themeProvider.themeColor().smallShadow,
                      ),
                      child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 40,fit: BoxFit.fitHeight,)),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 22,
                        width: 22,
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradient.getColorGradient("default"),
                        ),
                        child: FittedBox(child: Text("$rank")),
                      ),
                    )
                  ],
                ),
                SizedBox(width: 10,),
                Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 15,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
              ],
            ),
          );
        }
      },
    );
  }
}