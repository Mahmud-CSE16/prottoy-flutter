

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/cancel_widget.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/ask_question.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:provider/provider.dart';

class MarkAsQuestionDialog extends StatefulWidget {

  final AskQuestion askQuestion;

  MarkAsQuestionDialog({@required this.askQuestion});

  @override
  _AskQuestionDialogState createState() => _AskQuestionDialogState();
}

class _AskQuestionDialogState extends State<MarkAsQuestionDialog> {


  ThemeProvider themeProvider;

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String status;
  String reportNote;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    setState(() {
      status = widget.askQuestion.status;
      reportNote = widget.askQuestion.reportedNote;
    });

  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 15),
          margin: EdgeInsets.symmetric(horizontal:15),
          width: double.infinity,
          decoration: BoxDecoration(
            color: themeProvider.themeColor().cardColor,
            borderRadius: BorderRadius.circular(5),
            boxShadow: themeProvider.themeColor().wideShadow
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Question Mark As",style: TextStyle(fontSize: 18),),
                      CancelWidget(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        size: 30,
                      )
                    ],
                  ),

                  SizedBox(height: 5,),
                  Divider(),
                  SizedBox(height: 5,),

                  InkWell(
                    onTap: (){
                      setState(() {
                        status = "Solved";
                      });
                    },
                    child: Row(
                      children: [
                        ShaderMask(
                            shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
                            child: Icon(status == "Solved"? Icons.check_circle : CupertinoIcons.circle,size: 25,)),
                        SizedBox(width: 10, ),
                        Text("Solved", style: TextStyle(fontSize: 17),),
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  InkWell(
                    onTap: (){
                      setState(() {
                        status = "Report";
                      });
                    },
                    child: Row(
                      children: [
                        ShaderMask(
                            shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
                            child: Icon(status == "Report"? Icons.check_circle : CupertinoIcons.circle,size: 25,)),
                        SizedBox(width: 10, ),
                        Text("Report", style: TextStyle(fontSize: 17),),
                      ],
                    ),
                  ),


                  if(status == "Report") Container(
                    padding: EdgeInsets.only(left: 10),
                    child: Column(
                      children: [
                        SizedBox(height: 5,),
                        Divider(),
                        SizedBox(height: 5,),
                        InkWell(
                          onTap: (){
                            setState(() {
                              reportNote = "Wrong answered";
                            });
                          },
                          child: Row(
                            children: [
                              ShaderMask(
                                  shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
                                  child: Icon(reportNote == "Wrong answered"? Icons.check_circle : CupertinoIcons.circle,size: 20,)),
                              SizedBox(width: 10, ),
                              Text("Wrong answered", style: TextStyle(fontSize: 13),),
                            ],
                          ),
                        ),
                        SizedBox(height: 5,),
                        InkWell(
                          onTap: (){
                            setState(() {
                              reportNote = "Not responded within 30minutes";
                            });
                          },
                          child: Row(
                            children: [
                              ShaderMask(
                                  shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
                                  child: Icon(reportNote == "Not responded within 30minutes"? Icons.check_circle : CupertinoIcons.circle,size: 20,)),
                              SizedBox(width: 10, ),
                              Text("Not responded within 30minutes", style: TextStyle(fontSize: 13),),
                            ],
                          ),
                        ),
                        SizedBox(height: 5,),
                        InkWell(
                          onTap: (){
                            setState(() {
                              reportNote = "Late response after first reply";
                            });
                          },
                          child: Row(
                            children: [
                              ShaderMask(
                                  shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
                                  child: Icon(reportNote == "Late response after first reply"? Icons.check_circle : CupertinoIcons.circle,size: 20,)),
                              SizedBox(width: 10, ),
                              Text("Late response after first reply", style: TextStyle(fontSize: 13),),
                            ],
                          ),
                        ),
                        SizedBox(height: 5,),
                        InkWell(
                          onTap: (){
                            setState(() {
                              reportNote = "Not properly solved the question";
                            });
                          },
                          child: Row(
                            children: [
                              ShaderMask(
                                  shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
                                  child: Icon(reportNote == "Not properly solved the question"? Icons.check_circle : CupertinoIcons.circle,size: 20,)),
                              SizedBox(width: 10, ),
                              Text("Not properly solved the question", style: TextStyle(fontSize: 13),),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 15,),
                  if(status == "Solved" || (status == "Report" && reportNote !=null)) DefaultButton(onPressed: (){

                    onStatusUpdate();
                  }, buttonText: "Submit")

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }



  onStatusUpdate() {

    DocumentReference askQuestionDocument = FirebaseInstance().firestore.doc("AskQuestions/userQuestions/userQuestions/${widget.askQuestion.id}");

    setState(() {
      isLoading = true;
    });

    askQuestionDocument.update({
      "updatedAt": DateTime.now(),
      "status": status,
      "reportedNote": reportNote
    }).then((value){

      setState(() {
        isLoading = false;
      });

      Navigator.pop(context);

    }).catchError((onError){
      print('Failed to add user $onError');
    });


  }

}
