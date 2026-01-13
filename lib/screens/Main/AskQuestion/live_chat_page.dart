import 'dart:io';

import 'package:animations/animations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/get_picture_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/ask_question.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Main/AskQuestion/message_item.dart';
import 'package:prottoy/services/ask_question_services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';


class LiveChatPage extends StatefulWidget {
  
  static const String routeName = "live_chat_page";
  
  @override
  _LiveChatPageState createState() => _LiveChatPageState();
}

class _LiveChatPageState extends State<LiveChatPage> {

  DocumentReference userLastVisitRef = FirebaseFirestore.instance.collection("AskQuestions").doc("lastVisited").collection('users').doc(CurrentUserProvider().getUser().uid);


  @override
  void initState() {
    super.initState();

    userLastVisitRef.update({
      'userVisitedAt' : DateTime.now(),
    }).catchError((onError){
      if(onError.code == "not-found"){
        // userLastVisitRef.set({
        //   'userVisitedAt' : DateTime.now(),
        //   'prottoyVisitedAt' : DateTime.now(),
        // });
      }
    });


    // Chat in active banner
    if(!CommonProvider().appSettings.isLiveChatActive) WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ScaffoldMessenger.of(context).showMaterialBanner(
        MaterialBanner(
          backgroundColor: AppColor.defaultColor,
          forceActionsBelow: true,
          padding: EdgeInsets.only(top: 50,bottom: 15,left: 20,right: 20),
          content: Text("Dear learner, our Ask Question feature is currently inactive due to an update. We will resume this section soon with exciting new features. Stay Tuned!️"),
          contentTextStyle: TextStyle(color: Colors.white,fontSize: 16),
          actions: [
            SizedBox(
              width: 100,
              child: Material(
                shadowColor: Colors.transparent,
                elevation: 0,
                borderRadius: BorderRadius.circular(20),
                child: DefaultCircleButton(onPressed: (){
                  ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
                }, buttonText: "Okay"),
              ),
            ),
          ],
        )
      );
    });

  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: (){
        ScaffoldMessenger.of(context).clearMaterialBanners();
        Navigator.pop(context);
        return;
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              child: SvgPicture.asset("assets/svgs/chat-bg.svg",fit: BoxFit.cover,),
            ),
            SafeArea(
                top: false,
                bottom: true,
                child: ChatScreen()),
            Container(
              height: 140,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("chat"),height: 110, fit: BoxFit.fitHeight,),
                  ),
                  Positioned(
                    top: 35,
                    left: 15,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LeftArrowWidget(
                          gradient: AppGradient.getColorGradient("default"),
                          onTap: (){
                            Navigator.of(context).pop();
                          },
                        ),
                        //SizedBox(height: 15,),
                        //Text("Test yourself", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 110, fontWeight: FontWeight.w600),)
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 15,
                    child: InkWell(
                      onTap: ()async{
                        const url = 'tel:+8801300501395';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      child: Container(
                        height: 60,
                        width: 115,
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                height: 27,
                                width: 85,
                                alignment: Alignment.center,
                                padding: EdgeInsets.only(left: 10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(7),
                                    gradient: LinearGradient(
                                        colors: [
                                          AppColor.defaultColor,
                                          AppColor.defaultColor.withOpacity(.7),
                                        ]
                                    )
                                ),
                                child: Text("Call Us",style: TextStyle(color: Colors.white,fontSize: 13),),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: SvgPicture.asset(AppSvg.getPath("phone"),height: 40, fit: BoxFit.fitHeight,),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  ThemeProvider themeProvider;
  final _editTextController= TextEditingController();
  final listScrollController = ScrollController();
  DocumentSnapshot lastDocument;

  var listMessage;

  String questionType = "Support";
  File imageFile;
  String imageUrl;

  bool isImageLoading = false;
  bool isLoading = false;
  int documentLimit = 20;

  DocumentReference userLastVisitRef = FirebaseFirestore.instance.collection("AskQuestions").doc("lastVisited").collection('users').doc(CurrentUserProvider().getUser().uid);
  CollectionReference userChatRef = FirebaseFirestore.instance.collection("AskQuestions").doc("users").collection(CurrentUserProvider().getUser().uid);


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userLastVisitRef.update({
      'userVisitedAt' : DateTime.now(),
    }).catchError((onError){
      if(onError.code == "not-found"){

      }
    });

  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Column(
      children: [
        createListMessages(),

        //image upload indicator
        isImageLoading ? CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
        ):SizedBox(),


        createInputField(),
      ],
    );
  }

  createInputField() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Container(
        //   padding: EdgeInsets.only(left: 10,right: 3,top: 5,bottom: 5),
        //   margin: EdgeInsets.only(left: 10,top: 2),
        //   decoration: BoxDecoration(
        //       color: themeProvider.themeColor().defaultColor.withOpacity(.15),
        //       borderRadius: BorderRadius.circular(35)
        //   ),
        //   child: DropdownButton<String>(
        //     isDense: true,
        //     iconEnabledColor: themeProvider.themeColor().defaultColor,
        //     underline: SizedBox(),
        //     hint: Text("Select Subject",style: TextStyle(fontSize: 7),),
        //     items: ["Physics","Chemistry","Math","Biology","Support","Others"].map((String value) {
        //       return DropdownMenuItem(
        //         child: Text(value, style: TextStyle(
        //             color: themeProvider
        //                 .themeColor()
        //                 .textColor,
        //             fontSize: 10,
        //             fontWeight: FontWeight.w500),),
        //         value: value,
        //       );
        //     }).toList(),
        //     onChanged: (String value) {
        //       setState(() {
        //         questionType = value;
        //       });
        //     },
        //     value: questionType,
        //   ),
        // ),
        Expanded(
          child: Container(
            margin: EdgeInsets.only(left: 5,right: 10,top: 5,bottom: 5),
            decoration: BoxDecoration(
              color: themeProvider.themeColor().defaultColor.withOpacity(.15),
              borderRadius: BorderRadius.circular(35)
            ),
            child: Row(
              children: [
                IconButton(
                    icon: Icon(Icons.add_a_photo),
                    color: themeProvider.themeColor().defaultColor,
                    onPressed: (){
                      if(questionType!=null){
                        // showModal(
                        //     context: context,
                        //     builder: (context){
                        //       return GetPictureDialog(
                        //         onCamera: (){
                        //           pickImage(ImageSource.camera);
                        //         },
                        //         onGallery: (){
                        //           pickImage(ImageSource.gallery);
                        //         },
                        //       );
                        //     }
                        // );
                      }else{
                        Fluttertoast.showToast(msg: "Select subject first",gravity: ToastGravity.CENTER);
                      }
                    },
                ),
                Expanded(
                  child: Container(
                    child: TextFormField(
                      cursorColor: themeProvider.themeColor().textColor,
                      controller: _editTextController,
                      textInputAction: TextInputAction.newline,
                      enabled: false,
                      maxLines: null,
                      decoration: new InputDecoration(

                        hintText: "Ask anything",
                        hintStyle: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.3)),
                        fillColor: Colors.transparent,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 0,horizontal: 0),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  color: themeProvider.themeColor().defaultColor,
                  onPressed: ()=> onSendMessage(_editTextController.text, "um"),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  createListMessages() {
    return Expanded(

      child: StreamBuilder(
        stream: AskQuestionServices.getPreviousAskQuestions(limit: documentLimit),
        builder: (context,snapshot){
          APIResponse<List<QuestionReply>> apiResponse = snapshot.data;

          if(!snapshot.hasError && apiResponse != null) {
            List<QuestionReply> questionReplies = apiResponse.data;

            if(questionReplies!=null){


              if(questionReplies.isEmpty){
                return Center(child: Text("Need Help?\nAsk any thing",textAlign: TextAlign.center,style:TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 16),),);
              }


              return ListView.builder(
                padding: EdgeInsets.only(top: 120,bottom: 10,left: 15,right: 15),
                itemCount: questionReplies.length,
                reverse: true,
                itemBuilder: (context,index){

                  WidgetsBinding.instance.addPostFrameCallback((_){

                    if(documentLimit<=questionReplies.length && index==(documentLimit-1)){
                      if(mounted){
                        setState(() {
                          documentLimit+=10;
                        });
                      }
                    }

                  });

                  return MessageItem(index: index,message: questionReplies[index],);
                },
              );

            }else{
              return SizedBox();
            }

          }else{
            return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
          }
        },
      ),

      // child: PaginateFirestore(
      //   emptyDisplay: Center(child: Text("Ask Prottoy, Anything, Anytime!!!"),),
      //   padding: EdgeInsets.only(left: 7,right: 7,top: 140),
      //   scrollController: listScrollController,
      //   reverse: true,
      //   itemBuilderType: PaginateBuilderType.listView,
      //   itemBuilder:  (index,context,documentSnapshot)=> createItem(index,documentSnapshot.data()),
      //   query: userChatRef.orderBy('timestamp',descending: true),
      //   listeners: [
      //     refreshChangeListener
      //   ],
      // )
    );
  }


  onSendMessage(String message, String type) {

    // type = "um" its text msg
    // type = "up" its imageFile

    if(message.isNotEmpty && questionType !=null){

      _editTextController.clear();
      //add message

      userChatRef.add({
        'data': message,
        'type':type,
        'timestamp': DateTime.now(),
        'questionType': questionType,
      }).then((value){
        //listScrollController.animateTo(0.0, duration: Duration(microseconds: 400), curve: Curves.easeOut);

        //last visit update
        userLastVisitRef.update({
          'userVisitedAt' : DateTime.now(),
          'userLastMessageAt' : DateTime.now(),
        }).catchError((onError){
          if(onError.code == "not-found"){
            userLastVisitRef.set({
              'userVisitedAt' : DateTime.now(),
              'userLastMessageAt' : DateTime.now(),
              'prottoyVisitedAt' : DateTime.now(),
            });
          }
        });

      }).catchError((onError){
        print('Failed to add user $onError');
      });
    }else if(questionType == null && message.isNotEmpty){
      Fluttertoast.showToast(msg: "Select Subject",gravity: ToastGravity.CENTER);
    }

  }

  pickImage(ImageSource source) async{

    final pickedFile = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1080,
      maxHeight: 1080,
      imageQuality: 50,
    );

    if(pickedFile != null){

      imageFile =  File(pickedFile.path);

      uploadImageFile();

      setState(() {
        isImageLoading = true;
      });
    }

  }

  uploadImageFile() async {
    String fileName = CurrentUserProvider().getUser().uid+"_"+ DateTime.now().microsecondsSinceEpoch.toString();

    Reference reference = FirebaseStorage.instance.ref().child("AskQuestions/${CurrentUserProvider().getUser().uid}").child(fileName);

    UploadTask uploadTask =  reference.putFile(imageFile);

    uploadTask.whenComplete(() async{

      try{

        imageUrl = await reference.getDownloadURL();
        onSendMessage(imageUrl,"up");

      }catch(onError){
        Fluttertoast.showToast(msg: "Error occured, Please try again");
      }

      setState(() {
        isImageLoading = false;
      });

      print(imageUrl);

    }).catchError((onError){

      Fluttertoast.showToast(msg: "Error occured, Please try again");

      setState(() {
        isImageLoading = false;
      });
    });
    
  }
}
