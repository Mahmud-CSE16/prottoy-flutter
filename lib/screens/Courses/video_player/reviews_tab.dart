import 'dart:io';

import 'package:animations/animations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/dialogs/get_picture_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/review.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/video.dart';
import 'package:prottoy/screens/Courses/video_player/components/review_widget.dart';
import 'package:prottoy/services/review_services.dart';
import 'package:provider/provider.dart';

class ReviewsTab extends StatefulWidget {
  final Video video;

  ReviewsTab({this.video});

  @override
  _ReviewsTabState createState() => _ReviewsTabState();
}

class _ReviewsTabState extends State<ReviewsTab> with AutomaticKeepAliveClientMixin {

  ThemeProvider themeProvider;

  final _editTextController= TextEditingController();
  File imageFile;
  String imageUrl;

  int documentLimit = 10;
  bool isImageLoading = false;
  bool isLoading = false;
  double initialRating = 5.0;

  final listScrollController = ScrollController();

  CollectionReference reviewsRef = FirebaseFirestore.instance.collection("Courses/Videos/reviews");

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    return Column(
      children: [
        createListComment(),

        //image upload indicator
        isImageLoading ? CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
        ):SizedBox(),

        createInputField(),
      ],
    );
  }

  createListComment() {
    return Expanded(

      child: StreamBuilder(
        stream: ReviewServices.getReviews(widget.video.id,limit: documentLimit ),
        builder: (context,snapshot){
          APIResponse<List<Review>> apiResponse = snapshot.data;

          if(!snapshot.hasError && apiResponse != null) {
            List<Review> reviews = apiResponse.data;

            if(reviews!=null){

              return ListView.builder(
                padding: EdgeInsets.only(top: 10,bottom: 10,left: 15,right: 15),
                itemCount: reviews.length,
                reverse: true,
                itemBuilder: (context,index){

                  WidgetsBinding.instance.addPostFrameCallback((_){

                    if(documentLimit<=reviews.length && index==(documentLimit-1)){
                      if(mounted){
                        setState(() {
                          documentLimit+=10;
                        });
                      }
                    }

                  });

                  return ReviewWidget(review: reviews[index],);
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
        //   emptyDisplay: SizedBox(),
        //   padding: EdgeInsets.only(left: 7,right: 7,top: 10),
        //   scrollController: listScrollController,
        //   itemsPerPage: 10,
        //   reverse: true,
        //   itemBuilderType: PaginateBuilderType.listView,
        //   itemBuilder:  (index,context,documentSnapshot){
        //     Review review = Review.fromJson(documentSnapshot.data());
        //     review.id = documentSnapshot.id;
        //
        //     return ReviewWidget(review: review,);
        //   },
        //   query:  reviewsRef.where("videoID",isEqualTo: widget.video.id).orderBy('timestamp',descending: true),
        //   listeners: [
        //     refreshChangeListener
        //   ],
        // )
    );
  }

  createInputField() {
    return Container(
      margin: EdgeInsets.only(top: 5,bottom: 5),
      decoration: BoxDecoration(
          color: themeProvider.themeColor().defaultColor.withOpacity(.15),
          borderRadius: BorderRadius.only(topRight: Radius.circular(35),topLeft: Radius.circular(35),bottomLeft: Radius.circular(10),bottomRight: Radius.circular(10))
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top:5.0),
            child: RatingBar.builder(
              initialRating: initialRating,
              minRating: 1,
              unratedColor: Colors.grey.withOpacity(.7),
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, _) => Icon(
                Icons.star,
                color: themeProvider.themeColor().defaultColor,
              ),
              itemSize: 20,
              onRatingUpdate: (rating) {
                initialRating = rating;
              },
            ),
          ),
          Row(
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
                    hintText: "Write your review",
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
                onPressed: ()=> onSendComment(_editTextController.text, "text"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  onSendComment(String commentMessage, String type) {


    // type = "text" its text comment
    // type = "pic" its imageFile

    if(commentMessage.isNotEmpty){

      _editTextController.clear();
      //add message

      reviewsRef
          .add(Review(videoID: widget.video.id,uid: CurrentUserProvider().getUser().uid,data: commentMessage,type: type,repliedUsers: [],replyCount: 0,rating: initialRating,timestamp: DateTime.now()).toJson())
          .then((value){
        //listScrollController.animateTo(0.0, duration: Duration(microseconds: 400), curve: Curves.easeOut);

        //update commentCount
        DocumentReference videoRef = FirebaseInstance().firestore.doc("Courses/Videos/courseVideos/${widget.video.id}");
        videoRef.update({
          "ratingCount":FieldValue.increment(1),
          "totalRating":FieldValue.increment(5.0),
        });

      }).catchError((onError){
        print('Failed to add user $onError');
      });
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

    Reference reference = FirebaseStorage.instance.ref().child("Reviews/${widget.video.id}/${CurrentUserProvider().getUser().uid}").child(fileName);

    UploadTask uploadTask =  reference.putFile(imageFile);

    uploadTask.whenComplete(() async{

      try{

        imageUrl = await reference.getDownloadURL();
        onSendComment(imageUrl,"pic");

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

  @override
  bool get wantKeepAlive =>true;
}
