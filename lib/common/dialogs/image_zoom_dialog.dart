import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../colors.dart';

class ImageZoomDialog extends StatelessWidget {
  const ImageZoomDialog({
    Key key,
    @required this.imageUrl,
  }) : super(key: key);

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      child: Dialog(
        child: Container(
          child: CachedNetworkImage(

            placeholder: (context,url)=>Container(
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
                ),
              ),
              width: double.infinity,
            ),
            errorWidget: (context, url, error)=>SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,),
            imageUrl: imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,

          ),
        ),
      ),
    );
  }
}