
import 'dart:io';

import 'package:animations/animations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/cancel_widget.dart';
import 'package:prottoy/common/components/custom_dropdown_form_field.dart';
import 'package:prottoy/common/dialogs/get_picture_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/ask_question.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/services/ask_question_services.dart';
import 'package:provider/provider.dart';

class CreateQuestionDialog extends StatefulWidget {
  @override
  _AskQuestionDialogState createState() => _AskQuestionDialogState();
}

class _AskQuestionDialogState extends State<CreateQuestionDialog> {


  ThemeProvider themeProvider;

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _editTextController= TextEditingController();

  String questionType;
  String level = CurrentUserProvider().getUser().level;

  File imageFile;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          margin: EdgeInsets.symmetric(horizontal:20),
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
                      Text("Ask your question",style: TextStyle(fontSize: 16),),
                      CancelWidget(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        size: 30,
                      )
                    ],
                  ),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            CustomDropDownFromField(
                              themeProvider: themeProvider,
                              validator: (value){
                                if(value == null){
                                  return "Level field can't be empty";
                                }
                                return null;
                              },
                              items: getLevels().map((String level) {
                                return new DropdownMenuItem(
                                    value: level,
                                    child: Text(level, style: TextStyle(fontSize: 13.0),)
                                );
                              }).toList(),
                              labelAndHintText: "Level",
                              selectedValue: level,
                              onChanged: (value){
                                setState(() {
                                  level = value;
                                });
                              },),
                            SizedBox(height: 10,),
                            CustomDropDownFromField(
                              themeProvider: themeProvider,
                              validator: (value){
                                if(value == null){
                                  return "Subject field can't be empty";
                                }
                                return null;
                              },
                              items: ["Physics","Chemistry","Math","Biology","Others"].map((String questionType) {
                                return new DropdownMenuItem(
                                    value: questionType,
                                    child: Text(questionType, style: TextStyle(fontSize: 13.0),)
                                );
                              }).toList(),
                              labelAndHintText: "Subject",
                              selectedValue: questionType,
                              onChanged: (value){
                                setState(() {
                                  questionType = value;
                                });
                              },),
                          ],
                        ),
                      ),
                      SizedBox(width: 15,),
                      Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: (){
                            FocusScope.of(context).unfocus();
                            showModal(
                                context: context,
                                builder: (context){
                                  return GetPictureDialog(
                                    onCamera: (){
                                      pickImage(ImageSource.camera);
                                    },
                                    onGallery: (){
                                      pickImage(ImageSource.gallery);
                                    },
                                  );
                                }
                            );
                          },
                          child: Container(
                            height: 80,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: imageFile ==null ? Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(.5),
                                gradient: AppGradientTransparent.getColorGradient("default"),
                              ),
                              child: Center(
                                child: Icon(Icons.add_a_photo_outlined,size: 60,color: themeProvider.themeColor().defaultColor.withOpacity(.3),),
                              ),
                            ) : Stack(
                              children: [
                                Positioned.fill(child: Image.file(imageFile,fit: BoxFit.cover,)),
                                Positioned(
                                  top: 2,
                                  right: 2,
                                  child: InkWell(
                                    onTap: (){
                                      setState(() {
                                        imageFile = null;
                                      });
                                    },
                                    child: Icon(Icons.cancel,color: Colors.grey, size: 26,)
                                  )
                                )
                              ],
                            ),
                          )
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              color: themeProvider.themeColor().defaultColor.withOpacity(.15),
                              borderRadius: BorderRadius.circular(15)
                          ),
                          child: TextFormField(
                            cursorColor: themeProvider.themeColor().textColor,
                            controller: _editTextController,
                            textInputAction: TextInputAction.newline,
                            maxLines: 5,
                            minLines: 1,
                            autovalidateMode: AutovalidateMode.onUserInteraction,
                            validator: (value){
                              if(value.trim().isEmpty){
                                return "Please enter question/caption";
                              }else{
                                return null;
                              }
                            },
                            decoration: new InputDecoration(
                              isDense: true,
                              hintText: "Ask anything",
                              hintStyle: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.3)),
                              fillColor: Colors.transparent,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                            ),
                          ),
                        ),
                      ),
                      isLoading? Padding(
                        padding: const EdgeInsets.symmetric(horizontal:8.0),
                        child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,size: 38,),
                      ) : ShaderMask(
                        shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
                        child: IconButton(
                          icon: Icon(Icons.send,size: 40,),
                          color: themeProvider.themeColor().defaultColor,
                          onPressed: (){

                            if(_formKey.currentState.validate()){
                              createQuestion();
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }


  //Image Picker
  pickImage(ImageSource source) async{

    final pickedFile = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1080,
      maxHeight: 1080,
      imageQuality: 50,
    );

    if(pickedFile != null){

      setState(() {
        imageFile =  File(pickedFile.path);
      });

    }
  }


  //Upload Image to firebase storage
  createQuestion() async {

    setState(() {
      isLoading = true;
    });

    CollectionReference askQuestionCollection = FirebaseInstance().firestore.collection("AskQuestions/userQuestions/userQuestions");

    String documentId = askQuestionCollection.doc().id;

    if(imageFile != null){
      String fileName = DateTime.now().microsecondsSinceEpoch.toString()+"_QuestionImg";

      Reference reference = FirebaseStorage.instance.ref().child("askQuestionsImages/questions/$documentId").child(fileName);

      UploadTask uploadTask =  reference.putFile(imageFile);

      uploadTask.whenComplete(() async{

        try{

          String imageUrl = await reference.getDownloadURL();
          AskQuestion askQuestion = AskQuestion(id: documentId,questionBy: CurrentUserProvider().getUser().uid,questionText: _editTextController.text,questionImg: imageUrl,questionType: questionType,createdAt: DateTime.now(),updatedAt: DateTime.now(),level: level, status: "Enqueue",);

          sendQuestionToDB(askQuestion);

        }catch(onError){
          Fluttertoast.showToast(msg: "Image uploading error, please try again");

          setState(() {
            isLoading = false;
          });

        }

      }).catchError((onError){

        Fluttertoast.showToast(msg: "Image uploading error, please try again");

        setState(() {
          isLoading = false;
        });
      });
    }else{

      AskQuestion askQuestion = AskQuestion(id: documentId,questionBy: CurrentUserProvider().getUser().uid,questionText: _editTextController.text,questionType: questionType,createdAt: DateTime.now(),updatedAt: DateTime.now(),level: level, status: "Enqueue",);
      sendQuestionToDB(askQuestion);

    }

  }


  //set question to firestore
  sendQuestionToDB(AskQuestion askQuestion){

    AskQuestionServices.createAskQuestion(askQuestion).then((value){
      setState(() {
        isLoading = false;
      });

      if(value.data){
        Navigator.pop(context);
      }else{
        Fluttertoast.showToast(msg: "An error occurred, please try again");
      }

    });
  }

}
