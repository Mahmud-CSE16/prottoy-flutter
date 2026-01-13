import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/course_register_user.dart';
import 'package:prottoy/models/crash_course.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/my_routine.dart';
import 'package:prottoy/models/subscription.dart';
import 'package:prottoy/models/user_subscription.dart';
import 'package:prottoy/services/crash_course_services.dart';
import 'package:prottoy/services/my_routine_services.dart';
import 'package:prottoy/services/services.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:provider/provider.dart';

class CrashCourseRegistrationDialog extends StatefulWidget {

  final CrashCourse course;

  CrashCourseRegistrationDialog(this.course);

  @override
  _CrashCourseRegistrationDialogState createState() => _CrashCourseRegistrationDialogState();
}

class _CrashCourseRegistrationDialogState extends State<CrashCourseRegistrationDialog> {
  ThemeProvider themeProvider;

  final _formKey = GlobalKey<FormState>();

  int selectHSCBatch;
  TextEditingController admitCardNumberController = TextEditingController();
  TextEditingController registrationNumberController = TextEditingController();

  bool isSaving = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body:  Center(
        child: Container(
          padding: EdgeInsets.all(15),
          margin: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: themeProvider.themeColor().cardColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: themeProvider.themeColor().smallShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Free Register",style: TextStyle(fontSize: 22),),
              Divider(),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 5,),
                    CustomDropDownFromField(
                        themeProvider: themeProvider,
                        validator: (value){
                          if(value == null){
                            return "Please select HSC Batch";
                          }
                          return null;
                        },
                        items: [DateTime.now().year-2,DateTime.now().year-1,DateTime.now().year,DateTime.now().year+1,DateTime.now().year+2].map((int year) {
                          return new DropdownMenuItem(
                              value: year,
                              child: Text( "$year",maxLines: 1,style: TextStyle(fontSize: 15.0),)
                          );
                        }).toList(),
                        prefixIcon : Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: SvgPicture.asset(AppSvg.getPath("level")),
                        ),
                        labelAndHintText: "Select HSC Batch",
                        selectedValue: selectHSCBatch,
                        onChanged: (value){
                          setState(() {
                            FocusScope.of(context).requestFocus(FocusNode());
                            selectHSCBatch = value;
                          });
                        }
                    ),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                        controller: admitCardNumberController,
                        themeProvider: themeProvider,
                        validator: (String value){
                          if(value.isEmpty){
                            return "Field can't be empty";
                          }else if(value.length<6){
                            return "Roll Number should be 6 digits";
                          }
                          return null;
                        },
                        labelAndHintText: 'HSC Roll Number',
                        keyboardType:TextInputType.number,
                        prefixIcon : Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: SvgPicture.asset(AppSvg.getPath("join")),
                        ),
                        onChanged: (value){

                        }
                    ),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                        controller: registrationNumberController,
                        themeProvider: themeProvider,
                        validator: (value){
                          if(value.isEmpty){
                            return "Field can't be empty";
                          }else if(value.length<10){
                            return "Reg. Number should be 10 digits";
                          }
                          return null;
                        },
                        labelAndHintText: 'HSC Registration Number',
                        keyboardType:TextInputType.number,
                        prefixIcon : Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: SvgPicture.asset(AppSvg.getPath("join")),
                        ),
                        onChanged: (value){
                        }
                    ),
                    SizedBox(height: 25,),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: DefaultButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        buttonText: "Cancel",
                        linearGradient: AppGradient.getColorGradient("red"),
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: isSaving? Center(child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,size: 35,),) :SizedBox(
                      height: 40,
                      child: DefaultButton(
                        onPressed: (){

                          if(_formKey.currentState.validate()){


                            setState(() {
                              isSaving = true;
                            });

                            CourseRegisterUser registerUser = CourseRegisterUser(uid: CurrentUserProvider().getUser().uid,hscBatch: selectHSCBatch,admitCardNo: admitCardNumberController.text,registrationNo: registrationNumberController.text);

                            CrashCourseServices.courseRegister(widget.course.id,registerUser).then((value) async{
                              if(value){
                                showInSnackBar(context, "Registered Successfully", null);
                                Navigator.of(context).pop();

                                //App Subscription
                                if(widget.course.withFreeAppSubscription){
                                  DateTime startAt;
                                  DateTime endAt;

                                  UserSubscriptionCourse userSubscriptionCourse = SubscriptionProvider().userSubscription.app;

                                  //start time
                                  if(userSubscriptionCourse!=null && !userSubscriptionCourse.endAt.difference(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day)).isNegative){
                                    startAt = userSubscriptionCourse.endAt.add(Duration(days: 1));
                                    endAt = DateTime(startAt.year,startAt.month+1,startAt.day);
                                  }else{
                                    startAt = DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
                                    endAt = DateTime(DateTime.now().year,DateTime.now().month+1,DateTime.now().day);
                                  }

                                  // DateTime startAt = DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day);
                                  // DateTime endAt = DateTime(DateTime.now().year,DateTime.now().month+widget.offer.months,DateTime.now().day);

                                  userSubscriptionCourse = UserSubscriptionCourse(courseId:"app",name: "App",startAt: startAt,endAt: endAt);

                                  Subscription subscription = Subscription(userId: CurrentUserProvider().getUser().uid,isRenew: false,amount: 0,date: DateTime.now(),course: userSubscriptionCourse,description: "Free for ${widget.course.title}");

                                  //Subscription
                                  bool value = await SubscriptionServices.makeSubscription(subscription);

                                  print(value);
                                }
                                ////////

                              }else{
                                showInSnackBar(context, "Registration failed. Try again", null);
                                setState(() {
                                  isSaving = false;
                                });
                              }

                            });


                          }
                        },
                        buttonText: "Purchase",
                        linearGradient: AppGradient.getColorGradient("default"),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
