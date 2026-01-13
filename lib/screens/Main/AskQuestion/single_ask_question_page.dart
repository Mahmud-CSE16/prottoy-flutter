// import 'dart:async';
// import 'dart:io';
//
// import 'package:animations/animations.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_linkify/flutter_linkify.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:prottoy/common/commons.dart';
// import 'package:prottoy/common/components/ask_question_widget.dart';
// import 'package:prottoy/common/components/components.dart';
// import 'package:prottoy/common/dialogs/get_picture_dialog.dart';
// import 'package:prottoy/common/dialogs/image_zoom_dialog.dart';
// import 'package:prottoy/common/images.dart';
// import 'package:prottoy/common/providers/providers.dart';
// import 'package:prottoy/models/api_response.dart';
// import 'package:prottoy/models/ask_question.dart';
// import 'package:prottoy/singleton/firebase_instance.dart';
// import 'package:prottoy/singleton/singletons.dart';
// import 'package:prottoy/services/ask_question_services.dart';
// import 'package:provider/provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:timeago/timeago.dart' as timeago;
//
//
// class SingleAskQuestionPage extends StatefulWidget {
//
//   static const String routeName = "SingleAskQuestionPage";
//
//   final AskQuestion askQuestion;
//
//   SingleAskQuestionPage({@required this.askQuestion});
//
//   @override
//   _SingleAskQuestionPageState createState() => _SingleAskQuestionPageState();
// }
//
// class _SingleAskQuestionPageState extends State<SingleAskQuestionPage> {
//
//   ThemeProvider themeProvider;
//   final _controller = ScrollController();
//
//   final _editTextController= TextEditingController();
//   File imageFile;
//   String imageUrl;
//
//   bool isLoading = false;
//
//
//   @override
//   void dispose() {
//
//     AskQuestionServices.updateAskQuestionSeenAt(widget.askQuestion.id);
//
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     themeProvider = Provider.of<ThemeProvider>(context);
//
//     return Scaffold(
//       body: Stack(
//         children: [
//           SafeArea(
//             top: false,
//             child: Column(
//               children: [
//                 Expanded(
//                   child: StreamBuilder(
//                     stream: AskQuestionServices.getSingleAskQuestion(widget.askQuestion.id),
//                     builder: (context,snapshot){
//
//                       if(!snapshot.hasError){
//
//                         APIResponse<AskQuestion> apiResponse = snapshot.data;
//
//                         if(apiResponse!=null && apiResponse.data != null){
//
//                           AskQuestion streamAskQuestion = apiResponse.data;
//
//                           if(streamAskQuestion.replies!=null) print(streamAskQuestion.replies.length);
//
//                           Future.delayed(
//                             const Duration(milliseconds: 500),
//                             ()=> _controller.animateTo(
//                                 _controller.position.maxScrollExtent,
//                                 duration: Duration(milliseconds: 500),
//                                 curve: Curves.easeInSine,
//                               )
//                           );
//
//                           return ListView.builder(
//                             controller: _controller,
//                             padding: EdgeInsets.only(top: 85),
//                             itemCount: streamAskQuestion.replies!=null? streamAskQuestion.replies.length+1 : 1,
//                             itemBuilder: (context, index){
//                               if(index == 0) return AskQuestionWidget(askQuestion: streamAskQuestion, themeProvider: themeProvider,isReply: false,);
//
//                               return Padding(
//                                 padding: const EdgeInsets.symmetric(horizontal:10.0),
//                                 child: createReplyWidget(streamAskQuestion.replies[index-1]),
//                               );
//                             },
//                           );
//                         }else{
//                           return SizedBox();
//                         }
//
//                       }
//
//                       return Center(child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,),);
//                     },
//                   ),
//                 ),
//                 createInputField(),
//               ],
//             ),
//           ),
//           Container(
//             height: 80,
//             child: Stack(
//               children: [
//                 Positioned(
//                   bottom: 0,
//                   right: 0,
//                   child: Image.asset(ScreenTopRightBG.getPath("chat"),height: 80, fit: BoxFit.fitHeight,),
//                 ),
//                 Positioned(
//                   top: 35,
//                   left: 15,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       LeftArrowWidget(
//                         gradient: AppGradient.getColorGradient("default"),
//                         onTap: (){
//                           Navigator.of(context).pop();
//                         },
//                       ),
//                       //SizedBox(height: 15,),
//                       //Text("Test yourself", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 110, fontWeight: FontWeight.w600),)
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   //create input field
//   createInputField() {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
//       decoration: BoxDecoration(
//           color: themeProvider.themeColor().defaultColor.withOpacity(.15),
//           borderRadius: BorderRadius.circular(35)
//       ),
//       child: Row(
//         children: [
//           IconButton(
//             icon: Icon(Icons.add_a_photo),
//             color: themeProvider.themeColor().defaultColor,
//             onPressed: (){
//               showModal(
//                   context: context,
//                   builder: (context){
//                     return GetPictureDialog(
//                       onCamera: (){
//                         pickImage(ImageSource.camera);
//                       },
//                       onGallery: (){
//                         pickImage(ImageSource.gallery);
//                       },
//                     );
//                   }
//               );
//             },
//           ),
//           Expanded(
//             child: TextFormField(
//               cursorColor: themeProvider.themeColor().textColor,
//               controller: _editTextController,
//               maxLines: null,
//               decoration: new InputDecoration(
//                 isDense: true,
//                 hintText: "Write reply",
//                 hintStyle: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.3)),
//                 fillColor: Colors.transparent,
//                 border: InputBorder.none,
//                 contentPadding: EdgeInsets.symmetric(vertical: 0,horizontal: 10),
//               ),
//             ),
//           ),
//           isLoading? Padding(
//             padding: const EdgeInsets.symmetric(horizontal:8.0),
//             child: SpinKitCircle(size: 25,color: themeProvider.themeColor().defaultColor,),
//           ) : IconButton(
//             icon: Icon(Icons.send),
//             color: themeProvider.themeColor().defaultColor,
//             onPressed: (){
//               if(_editTextController.text != null || _editTextController.text.isNotEmpty){
//
//                 setState(() {
//                   isLoading = true;
//                 });
//
//                 onSendReply(_editTextController.text, "um");
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   //create reply widget
//   Widget createReplyWidget(QuestionReply questionReply) {
//
//     if(questionReply.type == "um" || questionReply.type=="up"){
//       return Align(
//         alignment: Alignment.centerRight,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Container(
//               margin: EdgeInsets.only(top: 10),
//               constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*.75),
//               padding: EdgeInsets.all(7.0),
//               decoration: BoxDecoration(
//                 color: themeProvider.themeColor().defaultColor.withOpacity(.2),
//                 borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12),bottomLeft: Radius.circular(12),bottomRight: Radius.circular(3)),
//               ),
//               clipBehavior: Clip.hardEdge,
//               child: questionReply.type == "um" ? Padding(
//                 padding: const EdgeInsets.symmetric(horizontal:8.0),
//                 child: Linkify(
//                   onOpen: (link) async {
//                     if (await canLaunch(link.url)) {
//                       await launch(link.url);
//                     } /*else {
//                       throw 'Could not launch $link';
//                     }*/
//                   },
//                   text:questionReply.data,style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),),
//               )
//                   :
//               InkWell(
//                 onTap: (){
//                   showModal(
//                       context: context,
//                       builder: (context)=>ImageZoomDialog(imageUrl: questionReply.data,)
//                   );
//                 },
//                 child: CachedNetworkImage(
//
//                   placeholder: (context,url)=>Container(
//                     child: Center(
//                       child: CircularProgressIndicator(
//                         valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
//                       ),
//                     ),
//                     width: double.infinity,
//                   ),
//                   errorWidget: (context, url, error)=>SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.cover,),
//                   imageUrl: questionReply.data,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//
//                 ),
//               ),
//             ),
//             Text("${timeago.format(questionReply.dateTime)}",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400)),
//           ],
//         ),
//       );
//     }else{
//       return Align(
//         alignment: Alignment.centerLeft,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               margin: EdgeInsets.only(top: 5),
//               constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*.75),
//               padding: EdgeInsets.all(7.0),
//               decoration: BoxDecoration(
//                 color: themeProvider.themeColor().defaultColor.withOpacity(.2),
//                 borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12),bottomLeft: Radius.circular(3),bottomRight: Radius.circular(12)),
//               ),
//               clipBehavior: Clip.hardEdge,
//               child: questionReply.type == "pm" ? Padding(
//                 padding: const EdgeInsets.symmetric(horizontal:8.0),
//                 child: Linkify(
//                   onOpen: (link) async {
//                     if (await canLaunch(link.url)) {
//                       await launch(link.url);
//                     } /*else {
//                       throw 'Could not launch $link';
//                     }*/
//                   },
//                   text:questionReply.data,style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500),),
//               )
//                   :
//               InkWell(
//                 onTap: (){
//                   showModal(
//                       context: context,
//                       builder: (context)=>ImageZoomDialog(imageUrl: questionReply.data,)
//                   );
//                 },
//                 child: CachedNetworkImage(
//
//                   placeholder: (context,url)=>Container(
//                     child: Center(
//                       child: CircularProgressIndicator(
//                         valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
//                       ),
//                     ),
//                     width: double.infinity,
//                   ),
//                   errorWidget: (context, url, error)=>SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.cover,),
//                   imageUrl: questionReply.data,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//
//                 ),
//               ),
//             ),
//             Text("${timeago.format(questionReply.dateTime)}",style: TextStyle(fontSize: 11,fontWeight: FontWeight.w400),)
//           ],
//         ),
//       );
//     }
//
//   }
//
//   pickImage(ImageSource imageSource) async{
//
//     final pickedFile = await ImagePicker().pickImage(
//       source: imageSource,
//       maxWidth: 1080,
//       maxHeight: 1080,
//       imageQuality: 50,
//     );
//
//     if(pickedFile != null){
//
//       imageFile =  File(pickedFile.path);
//
//       uploadImageFile();
//     }
//
//   }
//
//   onSendReply(String replyMessage, String type) {
//
//     DocumentReference askQuestionDocument = FirebaseInstance().firestore.doc("AskQuestions/userQuestions/userQuestions/${widget.askQuestion.id}");
//
//     if(replyMessage.isNotEmpty){
//
//       _editTextController.clear();
//
//       askQuestionDocument.update({
//         "updatedAt": DateTime.now(),
//         "lastReplyFromUser": DateTime.now(),
//         "replies" : FieldValue.arrayUnion([QuestionReply(repliedBy: CurrentUserProvider().getUser().uid,dateTime: DateTime.now(),data: replyMessage,type: type).toJson()])
//       }).then((value){
//
//         setState(() {
//           isLoading = false;
//         });
//
//       }).catchError((onError){
//         print('Failed to add user $onError');
//       });
//     }
//
//   }
//
//   uploadImageFile() async {
//
//     setState(() {
//       isLoading = true;
//     });
//
//     String fileName = DateTime.now().microsecondsSinceEpoch.toString();
//
//     Reference reference = FirebaseStorage.instance.ref().child("askQuestionsImages/questions/${widget.askQuestion.id}").child(fileName);
//
//     UploadTask uploadTask =  reference.putFile(imageFile);
//
//     uploadTask.whenComplete(() async{
//
//       try{
//
//         imageUrl = await reference.getDownloadURL();
//         onSendReply(imageUrl,"up");
//
//       }catch(onError){
//         Fluttertoast.showToast(msg: "Error occurred, Please try again");
//         setState(() {
//           isLoading = false;
//         });
//       }
//
//     }).catchError((onError){
//
//       Fluttertoast.showToast(msg: "Error occurred, Please try again");
//
//       setState(() {
//         isLoading = false;
//       });
//     });
//
//   }
// }
