import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/profile_item_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';

class PublicProfilePage extends StatefulWidget {

  static const String routeName = "PublicProfilePage";
  
  final AppUser user;
  PublicProfilePage({@required this.user});

  @override
  _PublicProfilePageState createState() => _PublicProfilePageState();
}

class _PublicProfilePageState extends State<PublicProfilePage> with  AutomaticKeepAliveClientMixin{

  ThemeProvider themeProvider;

  File imageFile;
  String imageUrl;

  bool isImageLoading = false;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 220,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("profile"),height: 190, fit: BoxFit.fitHeight,),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                        width: 150,
                        height: 150,
                        child: Stack(
                          children: [
                            Positioned(
                                top: 0,
                                left: 0,
                                right: 0,
                                child: Center(child: ClipOval(child: CachedNetworkImage(imageUrl: widget.user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 115,width: 115,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),))),
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: 55,
                                width: 140,
                                child: Stack(
                                  children: [
                                    Align(alignment: Alignment.bottomCenter,child: SvgPicture.asset(AppSvg.getPath("profileBadgeBg"),width: 140,fit: BoxFit.fitWidth,)),
                                    Center(
                                      child: StreamBuilder(
                                          stream: UserResultServices.getUserResult(uid: widget.user.uid),
                                          builder: (context, snapshot) {
                                            APIResponse<UserResult> apiResponse = snapshot.data;

                                            if (!snapshot.hasError && apiResponse != null) {
                                              UserResult userResult = apiResponse.data;

                                              if (userResult != null) {
                                                return Padding(
                                                  padding: const EdgeInsets.only(bottom:3.0),
                                                  child: Text(getCurrentBadge(userResult.points).name,style: TextStyle(color: Colors.white, fontSize: 18,fontWeight: FontWeight.w500),),
                                                );
                                              }
                                            }

                                            return SizedBox();
                                          }
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        )),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(widget.user.userType, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 10, fontWeight: FontWeight.w500),),
                  Text(widget.user.name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 22, fontWeight: FontWeight.w500),),
                  Text(widget.user.level == null || widget.user.level == ""? "Please complete profile" : widget.user.level , style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13),),
                  SizedBox(height: 10,),
                  if(widget.user.quote!=null && widget.user.quote.isNotEmpty)Text(widget.user.quote,textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().defaultColor, fontSize: 16, fontWeight: FontWeight.w500),),
                  SizedBox(height: 25,),
                  StreamBuilder(
                      stream: UserResultServices.getUserResult(uid: widget.user.uid),
                      builder: (context, snapshot) {
                        APIResponse<UserResult> apiResponse = snapshot.data;

                        if (!snapshot.hasError && apiResponse != null) {
                          UserResult userResult = apiResponse.data;

                          if (userResult != null) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text("Badge", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w400),),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(BadgeIcon.getPath(getCurrentBadge(userResult.points).name),width: 60,height: 60,),
                                    Text("${getCurrentBadge(userResult.points).name}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 21, fontWeight: FontWeight.w500),),
                                    Container(
                                      margin: EdgeInsets.symmetric(horizontal: 10),
                                      width: 2,
                                      height: 30,
                                      decoration: BoxDecoration(
                                          gradient: AppGradient.getColorGradient("Default"),
                                          borderRadius: BorderRadius.circular(2)
                                      ),
                                    ),
                                    Text("${userResult.points.toStringAsFixed(1)} pts", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),),
                                  ],
                                )
                              ],
                            );
                          }
                        }

                        return SizedBox();
                      }
                  ),

                  SizedBox(height: 25,),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Profile Details", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w400),),
                      if(widget.user.institutes!=null)Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(),
                          ProfileItem(themeProvider: themeProvider,text: "Institutes",iconPath: AppSvg.getPath('institute'),),
                          SizedBox(height: 7,),
                          Container(
                            padding: EdgeInsets.only(left: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if(widget.user.institutes["Varsity"].isNotEmpty) Text("Varsity: ${widget.user.institutes["Varsity"]}",style: TextStyle(color:themeProvider.themeColor().textColor, fontSize: 14,),),
                                if(widget.user.institutes["College"].isNotEmpty) Column(
                                  children: [
                                    SizedBox(height: 7,),
                                    Text("College: ${widget.user.institutes["College"]}",style: TextStyle(color:themeProvider.themeColor().textColor, fontSize: 14,),),
                                  ],
                                ),
                                if(widget.user.institutes["School"].isNotEmpty) Column(
                                  children: [
                                    SizedBox(height: 7,),
                                    Text("School: ${widget.user.institutes["School"]}",style: TextStyle(color:themeProvider.themeColor().textColor, fontSize: 14,),),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${widget.user.gender!=null && widget.user.gender.isNotEmpty ?widget.user.gender:"--"}",iconPath: AppSvg.getPath('gender'),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${widget.user.address!=null && widget.user.address.isNotEmpty? widget.user.address:"--"}",iconPath: AppSvg.getPath('location'),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${widget.user.district!=null && widget.user.district.isNotEmpty? widget.user.district:"--"}",iconPath: AppSvg.getPath('district'),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${widget.user.birthDate !=null?DateFormat("dd MMM, yyyy").format(widget.user.birthDate):"--"}",iconPath: AppSvg.getPath("cake"),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "Joined at ${DateFormat("dd MMM, yyyy").format(widget.user.createdAt)}",iconPath: AppSvg.getPath('join'),),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 15,),
          ],
        ),
      ),
    );
  }


  @override
  bool get wantKeepAlive => true;
}