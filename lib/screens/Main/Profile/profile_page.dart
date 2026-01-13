import 'dart:io';

import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:clipboard/clipboard.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/profile_item_widget.dart';
import 'package:prottoy/common/dialogs/get_picture_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/screens/Login/login_page.dart';
import 'package:prottoy/screens/Main/Profile/edit_profile_page.dart';
import 'package:prottoy/services/services.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with  AutomaticKeepAliveClientMixin{

  ThemeProvider themeProvider;
  CurrentUserProvider currentUserProvider;

  File imageFile;
  String imageUrl;

  bool isImageLoading = false;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 220,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("profile"),height: 190, fit: BoxFit.fitHeight,),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                        width: 150,
                        height: 150,
                        child: Stack(
                          children: [
                            Positioned(
                                top: 0,
                                left: 0,
                                right: 0,
                                child: Center(child: ClipOval(child: CachedNetworkImage(imageUrl: currentUserProvider.getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 115,width: 115,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),))),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: InkWell(
                                onTap: (){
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
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: themeProvider.themeColor().cardColor,
                                    shape: BoxShape.circle,
                                    boxShadow: [BoxShadow(color: themeProvider.themeColor().shadowColor , blurRadius: 2,offset: Offset(1,2))],
                                  ),
                                  child: Icon(Icons.edit,color: themeProvider.themeColor().defaultColor,size: 17,)),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: 55,
                                width: 140,
                                child: Stack(
                                  children: [
                                    Align(alignment: Alignment.bottomCenter,child: SvgPicture.asset(AppSvg.getPath("profileBadgeBg"),width: 140,fit: BoxFit.fitWidth,)),
                                    Center(
                                      child: StreamBuilder(
                                          stream: UserResultServices.getUserResult(),
                                          builder: (context, snapshot) {
                                            APIResponse<UserResult> apiResponse = snapshot.data;

                                            if (!snapshot.hasError && apiResponse != null) {
                                              UserResult userResult = apiResponse.data;

                                              if (userResult != null) {
                                                return Padding(
                                                  padding: const EdgeInsets.only(bottom:3.0),
                                                  child: Text(getCurrentBadge(userResult.points).name,style: TextStyle(color: Colors.white, fontSize: 18,fontWeight: FontWeight.w500),),
                                                );
                                              }
                                            }

                                            return SizedBox();
                                          }
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        )),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(currentUserProvider.getUser().userType, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 10, fontWeight: FontWeight.w500),),
                  Text(currentUserProvider.getUser().name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 22, fontWeight: FontWeight.w500),),
                  Text(currentUserProvider.getUser().level == null || currentUserProvider.getUser().level == ""? "Please complete profile" : currentUserProvider.getUser().level , style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13),),
                  if(currentUserProvider.getUser().quote!=null && currentUserProvider.getUser().quote.isNotEmpty)SizedBox(height: 10,),
                  if(currentUserProvider.getUser().quote!=null && currentUserProvider.getUser().quote.isNotEmpty)Text(currentUserProvider.getUser().quote,textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().defaultColor, fontSize: 16, fontWeight: FontWeight.w500),),
                  SizedBox(height: 25,),
                  StreamBuilder(
                    stream: UserResultServices.getUserResult(),
                    builder: (context, snapshot) {
                      APIResponse<UserResult> apiResponse = snapshot.data;

                      if (!snapshot.hasError && apiResponse != null) {
                        UserResult userResult = apiResponse.data;

                        if (userResult != null) {

                          if(getCurrentBadge(userResult.points).name == "Wizard"){
                            return Container(
                              margin: EdgeInsets.symmetric(vertical: 0),
                              decoration: BoxDecoration(
                                color: themeProvider.themeColor().cardColor,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: themeProvider.themeColor().wideShadow,
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child:  ClipRRect(
                                        borderRadius: BorderRadius.only(topRight: Radius.circular(10)),
                                        child: Image.asset(ScreenTopRightBG.getPath("default"),height: 45,)),
                                  ),
                                  Container(
                                    height: 90,
                                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
                                    child: Row(
                                      children: [
                                        Image.asset(BadgeIcon.getPath("Wizard"),height: 60,),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text("Congratulations!",style: TextStyle(color: AppColor.green,fontSize: 17,fontWeight: FontWeight.w600),),
                                              Text("You earned Wizard badge - you have truly studied hard. Keep up the good work to stay on top of your game.",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 11,fontWeight: FontWeight.w400),),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Next Badge", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w400),),
                              Row(
                                children: [
                                  Image.asset(BadgeIcon.getPath(getNextBadge(getCurrentBadge(userResult.points).name).name),width: 70,height: 70,),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("Total points: ${userResult.points.toStringAsFixed(1)} / ${getNextBadge(getCurrentBadge(userResult.points).name).points.floor()}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13, fontWeight: FontWeight.w500),),
                                        SizedBox(height: 5,),
                                        ClipRRect(
                                          borderRadius: BorderRadius.all(Radius.circular(10)),
                                          child: LinearProgressIndicator(
                                            minHeight: 8,
                                            value: userResult.points/getNextBadge(getCurrentBadge(userResult.points).name).points,
                                            valueColor: new AlwaysStoppedAnimation<Color>(themeProvider.themeColor().defaultColor),
                                            backgroundColor:themeProvider.themeColor().defaultColor.withOpacity(0.3),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              )
                            ],
                          );
                        }
                      }

                      return SizedBox();
                    }
                  ),

                  SizedBox(height: 30,),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Profile Details", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w400),),
                          InkWell(
                            onTap: (){
                              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>EditProfilePage()));
                            },
                            child: Icon(Icons.edit,color: themeProvider.themeColor().defaultColor,size: 22,)),
                        ],
                      ),
                      SizedBox(height: 20,),
                      InkWell(
                        onTap: (){
                          FlutterClipboard.copy('${currentUserProvider.getUser().uid}').then(( value ){
                            Fluttertoast.showToast(msg: "Copied to clipboard");
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                          decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(.5),
                              gradient: AppGradientTransparent.getColorGradient('default'),
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Row(
                            children: [
                              Expanded(child: ProfileItem(themeProvider: themeProvider,text: "User ID : ${currentUserProvider.getUser().uid}",iconPath: AppSvg.getPath('uid'),)),
                              SizedBox(width: 10,),
                              Container(
                                  padding: EdgeInsets.only(left: 13,right: 13,bottom: 5,top: 3),
                                  decoration: BoxDecoration(
                                      gradient: AppGradient.getColorGradient('default'),
                                      borderRadius: BorderRadius.circular(25)
                                  ),
                                  child: Text("Copy", style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w500),))
                            ],
                          ),
                        )
                      ),
                      SizedBox(height: 15,),
                      ProfileItem(themeProvider: themeProvider,text: currentUserProvider.getUser().email,iconPath: AppSvg.getPath('email'),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: currentUserProvider.getUser().phone,iconPath: AppSvg.getPath('phone'),),
                      if(currentUserProvider.getUser().institutes!=null)Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(),
                          ProfileItem(themeProvider: themeProvider,text: "Institutes",iconPath: AppSvg.getPath('institute'),),
                          SizedBox(height: 7,),
                          Container(
                            padding: EdgeInsets.only(left: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if(currentUserProvider.getUser().institutes["Varsity"].isNotEmpty) Text("Varsity: ${currentUserProvider.getUser().institutes["Varsity"]}",style: TextStyle(color:themeProvider.themeColor().textColor, fontSize: 14,),),
                                if(currentUserProvider.getUser().institutes["College"].isNotEmpty) Column(
                                  children: [
                                    SizedBox(height: 7,),
                                    Text("College: ${currentUserProvider.getUser().institutes["College"]}",style: TextStyle(color:themeProvider.themeColor().textColor, fontSize: 14,),),
                                  ],
                                ),
                                if(currentUserProvider.getUser().institutes["School"].isNotEmpty) Column(
                                  children: [
                                    SizedBox(height: 7,),
                                    Text("School: ${currentUserProvider.getUser().institutes["School"]}",style: TextStyle(color:themeProvider.themeColor().textColor, fontSize: 14,),),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${currentUserProvider.getUser().gender!=null && currentUserProvider.getUser().gender.isNotEmpty ?currentUserProvider.getUser().gender:"--"}",iconPath: AppSvg.getPath('gender'),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${currentUserProvider.getUser().address!=null && currentUserProvider.getUser().address.isNotEmpty? currentUserProvider.getUser().address:"--"}",iconPath: AppSvg.getPath('location'),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${currentUserProvider.getUser().district!=null && currentUserProvider.getUser().district.isNotEmpty? currentUserProvider.getUser().district:"--"}",iconPath: AppSvg.getPath('district'),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "${currentUserProvider.getUser().birthDate !=null?DateFormat("dd MMM, yyyy").format(currentUserProvider.getUser().birthDate):"--"}",iconPath: AppSvg.getPath("cake"),),
                      Divider(),
                      ProfileItem(themeProvider: themeProvider,text: "Joined at ${DateFormat("dd MMM, yyyy").format(currentUserProvider.getUser().createdAt)}",iconPath: AppSvg.getPath('join'),),
                      Divider(),
                      InkWell(
                        onTap: () async{
                          if(await GoogleSignIn().isSignedIn()) GoogleSignIn().disconnect();
                          //GoogleSignIn().signOut();
                          FirebaseInstance().auth.signOut();
                          Navigator.pushNamedAndRemoveUntil(context, LoginPage.routeName, (route) => false);
                        },
                        child: ProfileItem(themeProvider: themeProvider,text: "Sign Out",iconPath: AppSvg.getPath('signOut'),)
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 75,),
          ],
        ),
      ),
    );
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

    Reference reference = FirebaseStorage.instance.ref().child("userMetadata/${CurrentUserProvider().getUser().uid}");

    UploadTask uploadTask =  reference.putFile(imageFile);

    uploadTask.whenComplete(() async{

      try{

        imageUrl = await reference.getDownloadURL();

        CurrentUserProvider().getUser().photoUrl = imageUrl;

        UserServices.updateUser(CurrentUserProvider().getUser());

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
  bool get wantKeepAlive => true;
}