import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';

import '../colors.dart';
import 'components.dart';

class ChallengeUserWidgetWidget extends StatelessWidget {
  const ChallengeUserWidgetWidget({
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
    return Container(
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
          ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 50,width: 50,fit: BoxFit.fitHeight,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
          Expanded(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:8.0),
            child: Align(alignment: Alignment.centerLeft,child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(user.name, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17, fontWeight: FontWeight.w500),),
                if(user.level!=null) Text(user.level, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14, fontWeight: FontWeight.w500),),
              ],
            )),
          )),
          CancelWidget(
            onTap: onTap,
            size: 32,
            gradient: AppGradient.getColorGradient("red"),
          ),
        ],
      ),
    );
  }
}
