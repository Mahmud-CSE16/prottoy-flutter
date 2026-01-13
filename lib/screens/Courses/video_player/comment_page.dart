import 'dart:io';

import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/get_picture_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/comment.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/comment_reply.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Courses/video_player/components/comment_reply_widget.dart';
import 'package:prottoy/services/comment_services.dart';
import 'package:shimmer/shimmer.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class CommentPage extends StatefulWidget {

  static const String routeName = "comment_page";

  final Comment comment;

  CommentPage({@required this.comment});

  @override
  _CommentPageState createState() => _CommentPageState();
}

class _CommentPageState extends State<CommentPage> {

  ThemeProvider themeProvider;

  final _editTextController= TextEditingController();
  File imageFile;
  String imageUrl;

  bool isImageLoading = false;
  bool isLoading = false;


  CollectionReference repliesRef = FirebaseFirestore.instance.collection("Courses/Videos/commentReplies");


  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 110,
                      child: Stack(
                        children: [
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Image.asset(ScreenTopRightBG.getPath("interactiveCourses"),height: 110, fit: BoxFit.fitHeight,),
                          ),
                          Positioned(
                            top: 35,
                            left: 15,
                            child: Container(
                              height: 68,
                              child: FittedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    LeftArrowWidget(
                                      gradient: AppGradient.getColorGradient("interactiveCourses"),
                                      onTap: (){
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                    SizedBox(height: 10,),
                                    Text("Comment",style: TextStyle(fontSize: 17),)
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                      decoration: BoxDecoration(
                        color: themeProvider.themeColor().cardColor.withOpacity(.7),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: themeProvider.themeColor().smallShadow
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StreamBuilder(
                            stream: UserServices.getUser(widget.comment.uid),
                            builder: (context,snapshot){
                              APIResponse<AppUser> apiResponse = snapshot.data;

                              if(!snapshot.hasError && apiResponse != null) {
                                AppUser user = apiResponse.data;

                                if( user!= null) {
                                  return Row(
                                    children: [
                                      ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,fit: BoxFit.fitHeight,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
                                      SizedBox(width: 10,),
                                      Text(user.name,style: TextStyle(fontSize: 15),)
                                    ],
                                  );
                                }else{
                                  return Row(
                                    children: [
                                      ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,)),
                                      SizedBox(width: 10,),
                                      Text("User name",style: TextStyle(fontSize: 15),)
                                    ],
                                  );
                                }
                              }else{
                                return Shimmer.fromColors(
                                  baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
                                  highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
                                  child: Row(
                                    children: [
                                      ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,)),
                                      SizedBox(width: 10,),
                                      Text("User name",style: TextStyle(fontSize: 15),)
                                    ],
                                  ),
                                );
                              }
                            },
                          ),
                          /*Row(
                      children: [
                        ClipOval(child: CachedNetworkImage(imageUrl: currentUserProvider.getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,fit: BoxFit.fitHeight,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
                        SizedBox(width: 10,),
                        Text(currentUserProvider.getUser().name,style: TextStyle(fontSize: 15),)
                      ],
                    ),*/
                          Padding(
                            padding: const EdgeInsets.only(top:8.0,left: 8.0),
                            child: widget.comment.type == "text" ? Padding(
                              padding: const EdgeInsets.symmetric(horizontal:8.0),
                              child: Linkify(
                                onOpen: (link) async {
                                  if (await canLaunch(link.url)) {
                                    await launch(link.url);
                                  } /*else {
                                throw 'Could not launch $link';
                              }*/
                                },
                                text:widget.comment.data,style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),),
                            )
                                :
                            ClipRRect(
                              borderRadius: BorderRadius.circular(7),
                              child: InkWell(
                                onTap: (){
                                  showModal(
                                      context: context,
                                      builder: (context)=>Dialog(
                                        child: Container(
                                          child: InteractiveViewer(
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
                                              imageUrl: widget.comment.data,
                                              width: double.infinity,
                                              fit: BoxFit.cover,

                                            ),
                                          ),
                                        ),
                                      )
                                  );
                                },
                                child: CachedNetworkImage(

                                  placeholder: (context,url)=>Container(
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
                                      ),
                                    ),
                                    width: double.infinity,
                                  ),
                                  errorWidget: (context, url, error)=>SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.cover,),
                                  imageUrl: widget.comment.data,
                                  width: double.infinity,
                                  fit: BoxFit.cover,

                                ),
                              ),
                            ),
                          ),
                          Text(timeago.format(widget.comment.timestamp),style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400)),
                        ],
                      ),
                    ),
                    createListReply(),

                    //image upload indicator
                    isImageLoading ? CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
                    ):SizedBox(),
                  ],
                ),
              ),
            ),
            createInputField(),
          ],
        ),
      ),
    );
  }


  createListReply() {
    return StreamBuilder(
      stream: CommentServices.getReplies(widget.comment.id),
      builder: (context,snapshot){
        APIResponse<List<CommentReply>> apiResponse = snapshot.data;

        if(!snapshot.hasError && apiResponse != null) {
          List<CommentReply> replies = apiResponse.data;

          if (replies != null) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              margin: EdgeInsets.only(left: 15),
              child: Column(
                children: replies.map((reply) => CommentReplyWidget(reply: reply) ).toList(),
              ),
            );
          }else{
            return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
          }

        }else{
          return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
        }
      },
    );
  }

  createInputField() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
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
          ),
          Expanded(
            child: TextFormField(
              cursorColor: themeProvider.themeColor().textColor,
              controller: _editTextController,
              maxLines: null,
              decoration: new InputDecoration(
                isDense: true,
                hintText: "Write reply",
                hintStyle: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.3)),
                fillColor: Colors.transparent,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 0,horizontal: 10),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.send),
            color: themeProvider.themeColor().defaultColor,
            onPressed: ()=> onSendReply(_editTextController.text, "text"),
          ),
        ],
      ),
    );
  }

  onSendReply(String replyMessage, String type) {


    // type = "text" its text comment
    // type = "pic" its imageFile

    if(replyMessage.isNotEmpty){

      _editTextController.clear();
      //add message

      repliesRef
          .add(CommentReply(commentId: widget.comment.id,uid: CurrentUserProvider().getUser().uid,data: replyMessage,type: type,timestamp: DateTime.now()).toJson())
          .then((value){
        //listScrollController.animateTo(0.0, duration: Duration(microseconds: 400), curve: Curves.easeOut);

        //update replayCount and Users to comment
        DocumentReference videoRef = FirebaseInstance().firestore.doc("Courses/Videos/comments/${widget.comment.id}");
        videoRef.update({
          "replyCount":FieldValue.increment(1),
          "repliedUsers":FieldValue.arrayUnion([CurrentUserProvider().getUser().uid]),
        });

      }).catchError((onError){
        print('Failed to add user $onError');
      });
    }

  }

  pickImage(ImageSource imageSource) async{

    final pickedFile = await ImagePicker().pickImage(
      source: imageSource,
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

    Reference reference = FirebaseStorage.instance.ref().child("CommentReplies/${widget.comment.id}/${CurrentUserProvider().getUser().uid}").child(fileName);

    UploadTask uploadTask =  reference.putFile(imageFile);

    uploadTask.whenComplete(() async{

      try{

        imageUrl = await reference.getDownloadURL();
        onSendReply(imageUrl,"pic");

      }catch(onError){
        Fluttertoast.showToast(msg: "Error occurred, Please try again");
      }

      setState(() {
        isImageLoading = false;
      });

      print(imageUrl);

    }).catchError((onError){

      Fluttertoast.showToast(msg: "Error occurred, Please try again");

      setState(() {
        isImageLoading = false;
      });
    });

  }
}
