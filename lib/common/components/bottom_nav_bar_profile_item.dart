import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:provider/provider.dart';

import '../images.dart';

// ignore: must_be_immutable
class BottomNavProfileItem extends StatelessWidget {

  final bool isTaped;
  final Function onTap;

  BottomNavProfileItem({this.isTaped,this.onTap});

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: isTaped ?Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: themeProvider.bottomNavTheme().color,width: 7),
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF75CBBF),
                    Color(0xFF075E54),
                  ]
              )
          ),
          child: Center(
            child: ClipOval(child: CachedNetworkImage(imageUrl: CurrentUserProvider().getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 56,width: 56,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
          ),
        ) : Center(child: Padding(
          padding: const EdgeInsets.only(top:15.0),
          child: ClipOval(child: CachedNetworkImage(imageUrl: CurrentUserProvider().getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,width: 35,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
        )),
      ),
    );
  }
}