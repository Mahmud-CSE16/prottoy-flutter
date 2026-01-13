import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/PublicProfile/public_profile_page.dart';

import '../commons.dart';
import 'components.dart';

class UserListItemWidget extends StatelessWidget {
  const UserListItemWidget({
    Key key,
    @required this.themeProvider,
    @required this.user,
    @required this.onTap,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final Function onTap;
  final AppUser user;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 15,vertical: 7),
        padding: EdgeInsets.symmetric(vertical:10.0,horizontal: 15),
        width: double.infinity,
        height: 70,
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: themeProvider.themeColor().smallShadow,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
              onTap: (){
                Navigator.of(context).pushNamed(PublicProfilePage.routeName,arguments: user);
              },
              child: ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 50,width: 50,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),)),
            Expanded(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal:8.0),
              child: Align(alignment: Alignment.centerLeft,child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(user.name, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 16, fontWeight: FontWeight.w500),),
                  if(user.level !=null || user.district!=null) Row(
                    children: [
                      if(user.level!=null) Text(user.level, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 13, fontWeight: FontWeight.w400),),

                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        width: 1.5,
                        height: 13,
                        color:themeProvider.themeColor().defaultColor,
                      ),

                      if(user.district!=null) Text(user.district, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 13, fontWeight: FontWeight.w400),),
                    ],
                  ),
                ],
              )),
            )),
            RightArrowWidget(size: 30,),
          ],
        ),
      ),
    );
  }
}
