import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/custom_dropdown_form_field.dart';
import 'package:prottoy/common/components/default_button.dart';
import 'package:prottoy/common/constants.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/UserOfflineCenter.dart';
import 'package:prottoy/models/course_subscription.dart';
import 'package:prottoy/services/college_admission_course_services.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:provider/provider.dart';

class SelectOfflineCenterDialog{
  BuildContext context;
  SelectOfflineCenterDialog({@required this.context});

  ThemeProvider themeProvider;


  //showDeleteDialog
  Future<dynamic> showDialog({CourseSubscription course}) {

    themeProvider = Provider.of<ThemeProvider>(context,listen: false);

    return showModal(
      context: context,
      useRootNavigator: true,
      configuration: FadeScaleTransitionConfiguration(barrierDismissible: false),
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: OfflineCenterDialog(course: course,) ,
      ),
    );
  }
}


class OfflineCenterDialog extends StatefulWidget {
  const OfflineCenterDialog({Key key, @required this.course}) : super(key: key);

  final CourseSubscription course;
  @override
  State<OfflineCenterDialog> createState() => _OfflineCenterDialogState();
}

class _OfflineCenterDialogState extends State<OfflineCenterDialog> {
  ThemeProvider themeProvider;

  OfflineCenterZone selectedZone;
  OfflineCenter selectedCenter;

  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of<ThemeProvider>(context,listen: false);
    final _formKey = GlobalKey<FormState>();

    return Container(
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: themeProvider.themeColor().backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Select Offline Exam Center",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w600),),
          Divider(color: themeProvider.themeColor().defaultColor,height: 20,),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 5,),
                Text("Select Offline Zone",style: TextStyle(fontSize: 14.0,fontWeight: FontWeight.w600)),
                SizedBox(height: 3,),
                CustomDropDownFromField(
                  themeProvider: themeProvider,
                  validator: (value){
                    if(value == null){
                      return "Please select offline zone";
                    }
                    return null;
                  },
                  items: widget.course.offlineCenterZones.map((OfflineCenterZone offlineZone) {
                    return new DropdownMenuItem(
                        value: offlineZone,
                        child: Text(offlineZone.zoneName, style: TextStyle(fontSize: 15.0),)
                    );
                  }).toList(),
                  labelAndHintText: "Select Zone",
                  selectedValue: selectedZone,
                  onChanged: (value){
                    if(selectedZone != value){
                      setState(() {
                        selectedCenter = null;
                        selectedZone = value;
                      });
                    }

                  },
                ),
                SizedBox(height: 10,),
                Text("Select Offline Center",style: TextStyle(fontSize: 14.0,fontWeight: FontWeight.w600)),
                SizedBox(height: 3,),
                CustomDropDownFromField(
                  themeProvider: themeProvider,
                  validator: (value){
                    if(value == null){
                      return "Please select offline center";
                    }
                    return null;
                  },
                  items: selectedZone == null? null:selectedZone.centers.map((OfflineCenter center) {
                    return new DropdownMenuItem(
                        value: center,
                        child: Text(center.name, style: TextStyle(fontSize: 15.0),)
                    );
                  }).toList(),
                  labelAndHintText: "Select Offline Center",
                  selectedValue: selectedCenter,
                  onChanged: (value){
                    selectedCenter = value;
                  },
                ),
                SizedBox(height: 15,),
                Row(
                  children: [
                    Expanded(
                      child: DefaultButton(
                          onPressed: () async{
                            // if(_formKey.currentState.validate()){
                            //
                            //   UserOfflineCenter offlineCenter = UserOfflineCenter(
                            //     userId: CurrentUserProvider().getUser().uid,
                            //     userName: CurrentUserProvider().getUser().name,
                            //     userEmail: CurrentUserProvider().getUser().email,
                            //     userPhone: CurrentUserProvider().getUser().phone,
                            //     isWantOfflineExam: false,
                            //     submittedAt: DateTime.now(),
                            //   );
                            //
                            //   CollegeAdmissionCourseServices.addOfflineCenter(offlineCenter.userId, offlineCenter);
                            //
                            //   Navigator.of(context).pop();
                            // }

                              Navigator.of(context).pop();
                          },
                          buttonText: "Cancel",
                          linearGradient: AppGradient.getColorGradient('red'),
                      ),
                    ),
                    SizedBox(width: 5,),
                    Expanded(
                      child: DefaultButton(
                        onPressed: () async{
                          if(_formKey.currentState.validate()){

                            UserOfflineCenter offlineCenter = UserOfflineCenter(
                              userId: CurrentUserProvider().getUser().uid,
                              userName: CurrentUserProvider().getUser().name,
                              userEmail: CurrentUserProvider().getUser().email,
                              userPhone: CurrentUserProvider().getUser().phone,
                              offlineZone: selectedZone.zoneName,
                              offlineCenter: selectedCenter.name,
                              isWantOfflineExam: true,
                              submittedAt: DateTime.now(),
                            );

                            CollegeAdmissionCourseServices.addOfflineCenter(offlineCenter.userId, offlineCenter);

                            Navigator.of(context).pop();
                          }
                        },
                        buttonText: "Submit"
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
