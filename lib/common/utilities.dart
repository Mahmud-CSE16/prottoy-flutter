import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';

class Utility{
  static showLoadingDialog(BuildContext context){
    showModal(
        configuration: const FadeScaleTransitionConfiguration(barrierDismissible: false),
        context: context,
        builder:(context) => SpinKitCircle(size: 85,color: AppColor.defaultColor,)
    );
  }
}