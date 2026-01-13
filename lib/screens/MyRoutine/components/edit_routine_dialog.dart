import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/my_routine.dart';
import 'package:prottoy/services/my_routine_services.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class EditRoutineDialog extends StatefulWidget {
  
  final MyRoutine myRoutine;

  EditRoutineDialog({@required this.myRoutine});
  
  @override
  _EditRoutineDialogState createState() => _EditRoutineDialogState();
}

class _EditRoutineDialogState extends State<EditRoutineDialog> {
  ThemeProvider themeProvider;

  final _formKey = GlobalKey<FormState>();

  SubjectCourse selectedSubject;
  String selectedChapter;
  TextEditingController noOfVideosController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();

  DateTime date;
  DateTime startAt;
  DateTime endAt;

  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    if(widget.myRoutine != null){
      date = widget.myRoutine.date;
      startAt = widget.myRoutine.startAt;
      endAt = widget.myRoutine.endAt;

      noOfVideosController.text = widget.myRoutine.noOfVideos.toString();
      dateController.text = dateController.text = DateFormat("dd MMM, yy").format(date);
      startTimeController.text = DateFormat.jm().format(startAt);
      endTimeController.text = DateFormat.jm().format(endAt);
    }

  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body:  StreamBuilder(
        stream: SubjectServices.getSubjects(),
        builder: (context, snapshot) {
          APIResponse<List<SubjectCourse>> apiResponse = snapshot.data;

          if (!snapshot.hasError && apiResponse != null) {
            List<SubjectCourse> subjects = apiResponse.data;

            if (subjects != null) {

              //selectedSubject.chapters.indexWhere((element) => element == "m");
              List<DropdownMenuItem<dynamic>> dropDownList = [];

              if(selectedSubject == null){
                selectedSubject = subjects.where((element) => element.name == widget.myRoutine.subject).first;
                selectedChapter = selectedSubject.chapters[widget.myRoutine.chapterNumber-1];
              }

              return Center(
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
                      Text("Edit Routine",style: TextStyle(fontSize: 22),),
                      Divider(),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            SizedBox(height: 5,),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomDropDownFromField(
                                    themeProvider: themeProvider,
                                    validator: (value){
                                      if(value == null){
                                        return "Please select Subject";
                                      }
                                      return null;
                                    },
                                    items: subjects.map((SubjectCourse subject) {
                                      return new DropdownMenuItem(
                                          value: subject,
                                          child: Text(subject.name, maxLines: 1, style: TextStyle(fontSize: 11.0),)
                                      );
                                    }).toList(),
                                    prefixIcon : null,
                                    labelAndHintText: "Subject",
                                    selectedValue: selectedSubject,
                                    onChanged: (value){
                                      if(selectedSubject==null || selectedSubject.id != value.id) {
                                        setState(() {
                                          FocusScope.of(context).requestFocus(
                                              FocusNode());
                                          selectedSubject = value;
                                          selectedChapter = null;
                                        });
                                      }
                                    },),
                                ),
                                SizedBox(width: 7,),
                                Expanded(
                                  flex: 2,
                                  child: CustomDropDownFromField(
                                    themeProvider: themeProvider,
                                    validator: (value){
                                      if(value == null){
                                        return "Please select Chapter";
                                      }
                                      return null;
                                    },
                                    items: selectedSubject !=null? selectedSubject.chapters.map((dynamic chapter) {
                                      return new DropdownMenuItem(
                                          value: chapter,
                                          child: Text( "${selectedSubject.chapters.indexWhere((element) => element == "$chapter")+1}. $chapter",maxLines: 2,style: TextStyle(fontSize: 10.0),)
                                      );
                                    }).toList():dropDownList,
                                    prefixIcon : null,
                                    labelAndHintText: "Chapter",
                                    selectedValue: selectedChapter,
                                    onChanged: selectedSubject != null?(value){
                                      setState(() {
                                        FocusScope.of(context).requestFocus(FocusNode());
                                        selectedChapter = value;
                                      });
                                    }:null,),
                                ),
                                SizedBox(width: 7,),
                                Expanded(
                                  child: CustomTextFormField(
                                      controller: noOfVideosController,
                                      themeProvider: themeProvider,
                                      validator: (value){
                                        if(value.isEmpty){
                                          return "Field can't be empty";
                                        }
                                        return null;
                                      },
                                      labelAndHintText: 'No. Of Videos',
                                      keyboardType:TextInputType.number,
                                      prefixIcon: null,
                                      onChanged: (value){
                                        FocusScope.of(context).requestFocus(FocusNode());
                                      }
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 15,),
                            Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () async{
                                      date = await showDatePicker(
                                        initialEntryMode: DatePickerEntryMode.calendar,
                                        context: context,
                                        initialDate: date!=null?date:DateTime.now(),
                                        firstDate: DateFormat("dd-MM-yyyy").parse("01-01-1971"),
                                        lastDate: DateTime(DateTime.now().year+5),
                                        currentDate: date == null? DateTime.now() : date,
                                        builder: (BuildContext context, Widget child) {
                                          return Theme(
                                            data: ThemeData.light().copyWith(
                                              colorScheme: ColorScheme.light(primary: AppColor.defaultColor),
                                              buttonTheme: ButtonThemeData(
                                                  textTheme: ButtonTextTheme.primary
                                              ),
                                            ),
                                            child: child,
                                          );
                                        },
                                      );
                                      if(date!=null) dateController.text = DateFormat("dd MMM, yy").format(date);
                                    },
                                    child: CustomTextFormField(
                                        controller: dateController,
                                        themeProvider: themeProvider,
                                        enabled: false,
                                        validator: (value){
                                          return null;
                                        },
                                        labelAndHintText: 'Date',
                                        keyboardType:TextInputType.name,
                                        prefixIcon: null,
                                        onChanged: (value){
                                          FocusScope.of(context).requestFocus(FocusNode());
                                        }
                                    ),
                                  ),
                                ),
                                SizedBox(width: 7,),
                                Expanded(
                                  child: InkWell(
                                    onTap: () async{
                                      showTimePicker(
                                        context: context,
                                        initialTime: startAt != null? TimeOfDay.fromDateTime(startAt) :TimeOfDay.now(),
                                      ).then((value) {
                                        if(value!=null) {
                                          startAt = DateFormat.jm().parse(value.format(context));
                                          startTimeController.text = value.format(context);
                                        }
                                      });
                                    },
                                    child: CustomTextFormField(
                                        controller: startTimeController,
                                        themeProvider: themeProvider,
                                        enabled: false,
                                        validator: (value){
                                          if(value.isEmpty){
                                            return "Field can't be empty";
                                          }
                                          return null;
                                        },
                                        labelAndHintText: 'Start Time',
                                        keyboardType:TextInputType.name,
                                        prefixIcon: null,
                                        onChanged: (value){
                                          FocusScope.of(context).requestFocus(FocusNode());
                                        }
                                    ),
                                  ),
                                ),
                                SizedBox(width: 7,),
                                Expanded(
                                  child: InkWell(
                                    onTap: () async{
                                      showTimePicker(
                                        context: context,
                                        initialTime: endAt != null? TimeOfDay.fromDateTime(endAt) :TimeOfDay.now(),
                                      ).then((value) {
                                        if(value != null) {
                                          endAt = DateFormat.jm().parse(value.format(context));
                                          endTimeController.text = value.format(context);
                                        }
                                      });
                                    },
                                    child: CustomTextFormField(
                                        controller: endTimeController,
                                        themeProvider: themeProvider,
                                        enabled: false,
                                        validator: (value){
                                          if(value.isEmpty){
                                            return "Field can't be empty";
                                          }
                                          return null;
                                        },
                                        labelAndHintText: 'End Time',
                                        keyboardType:TextInputType.name,
                                        prefixIcon: null,
                                        onChanged: (value){}
                                    ),
                                  ),
                                ),
                              ],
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
                            child: isSaving? Center(child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,size: 35,),) : SizedBox(
                              height: 40,
                              child: DefaultButton(
                                onPressed: (){

                                  if(startAt.compareTo(endAt)>0){
                                    Fluttertoast.showToast(msg: "Make sure start time less than end time.",toastLength: Toast.LENGTH_LONG);
                                    return;
                                  }

                                  if(_formKey.currentState.validate()){


                                    MyRoutine myRoutine = MyRoutine(selectedSubject.name, selectedChapter, selectedSubject.chapters.indexWhere((element) => element == "$selectedChapter")+1, int.tryParse(noOfVideosController.text) ?? 0, startAt, endAt,date);

                                    if(DateTime(myRoutine.date.year,myRoutine.date.month,myRoutine.date.day,myRoutine.startAt.hour,myRoutine.startAt.minute).subtract(Duration(minutes: 30)).compareTo(DateTime.now())<1){
                                      Fluttertoast.showToast(msg: "Please make routine for future\n(at least current+30minutes later)",toastLength: Toast.LENGTH_LONG);
                                      return;
                                    }

                                    setState(() {
                                      isSaving = true;
                                    });

                                    myRoutine.id = widget.myRoutine.id;

                                    if(date == widget.myRoutine.date){
                                      MyRoutineServices.editMyRoutine(myRoutine).then((value){
                                        if(value){
                                          Navigator.of(context).pop();
                                        }else{
                                          setState(() {
                                            isSaving = false;
                                          });
                                          Fluttertoast.showToast(msg: "Routine is not create. Please try again.");
                                        }
                                      });
                                    }else{
                                      MyRoutineServices.deleteRoutine(widget.myRoutine);

                                      MyRoutineServices.createMyRoutine(myRoutine).then((value){
                                        if(value){
                                          Navigator.of(context).pop();
                                        }else{
                                          setState(() {
                                            isSaving = false;
                                          });
                                          Fluttertoast.showToast(msg: "Routine is not create. Please try again.");
                                        }
                                      });
                                    }
                                  }
                                },
                                buttonText: "Save",
                                linearGradient: AppGradient.getColorGradient("default"),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            }
          }
          return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
        }
      ),
    );
  }
}
