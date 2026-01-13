//monthly user info
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:marquee_widget/marquee_widget.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/user.dart';
import 'package:prottoy/screens/PublicProfile/public_profile_page.dart';
import 'package:prottoy/services/user_services.dart';
import 'package:shimmer/shimmer.dart';

import '../images.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    Key key,
    @required this.userId,
    @required this.themeProvider,
  }) : super(key: key);

  final String userId;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: UserServices.getUser(userId),
      builder: (context,snapshot){
        APIResponse<AppUser> apiResponse = snapshot.data;

        if(!snapshot.hasError && apiResponse != null) {
          AppUser _user = apiResponse.data;

          if( _user!= null) {
            return InkWell(
              onTap: (){
                Navigator.of(context).pushNamed(PublicProfilePage.routeName,arguments: _user);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 5,right: 5),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      //boxShadow: themeProvider.themeColor().smallShadow,
                    ),
                    child:CachedNetworkImage(imageUrl: _user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 55,width: 55,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 0,vertical: 2),
                    width: 55,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(.3),
                      borderRadius: BorderRadius.circular(7),
                      gradient: AppGradient.getColorGradient("default")
                    ),
                    child: Marquee(
                      child:Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text(_user.name,style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500),),
                      ),
                      direction: Axis.horizontal,
                      textDirection : TextDirection.ltr,
                      animationDuration: Duration(milliseconds: 2000),
                      pauseDuration: Duration(milliseconds: 500),
                      directionMarguee: DirectionMarguee.TwoDirection,

                    ),
                  )
                ],
              ),
            );
          }else{
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 5,right: 5),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    //boxShadow: themeProvider.themeColor().smallShadow,
                  ),
                  child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 60,width: 60,fit: BoxFit.fitHeight,)),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5,vertical: 2),
                  width: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: Colors.red.withOpacity(.3),
                      borderRadius: BorderRadius.circular(7),
                      gradient: AppGradient.getColorGradient("default")
                  ),
                  child: Text("Teacher",style: TextStyle(fontSize: 10)),
                )
              ],
            );
          }
        }else{
          return Shimmer.fromColors(
            baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
            highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 5,right: 5),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    //boxShadow: themeProvider.themeColor().smallShadow,
                  ),
                  child: ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 60 ,width: 60,fit: BoxFit.fitHeight,)),
                ),
                Container(
                  width: 60,
                  height: 15,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                  ),
                )
              ],
            ),
          );
        }
      },
    );
  }
}