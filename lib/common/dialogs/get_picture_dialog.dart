import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';

class GetPictureDialog extends StatelessWidget {

  final Function onCamera;
  final Function onGallery;

  GetPictureDialog({this.onCamera,this.onGallery});

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context,listen: false);

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: (){
                onCamera();
                //pickImage(ImageSource.camera);
                Navigator.of(context).pop();
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(AppSvg.getPath("camera"),height: 40,),
                  Text("Camera")
                ],
              ),
            ),
            InkWell(
              onTap: (){
                onGallery();
                //pickImage(ImageSource.gallery);
                Navigator.of(context).pop();
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(AppSvg.getPath("gallery"),height: 40,),
                  Text("Gallery")
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
