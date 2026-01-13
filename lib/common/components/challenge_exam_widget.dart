import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/challenge_exam.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Exam/challenge/challenge_exam_page.dart';
import 'package:prottoy/services/challenge_exam_services.dart';
import 'package:prottoy/services/user_services.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

// ignore: must_be_immutable
class ChallengeExamWidget extends StatefulWidget {
  
  final ChallengeExam challengeExam;
  
  ChallengeExamWidget({@required this.challengeExam});

  @override
  _ChallengeExamWidgetState createState() => _ChallengeExamWidgetState();
}

class _ChallengeExamWidgetState extends State<ChallengeExamWidget> {
  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return InkWell(
      onTap: (){
        if(widget.challengeExam.participant1.isTaken && widget.challengeExam.participant2.isTaken){
          showModal(
              context: context,
              builder: (context){
                return Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                        color: themeProvider.themeColor().cardColor,
                        borderRadius: BorderRadius.circular(5)
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              StreamBuilder(
                                stream: UserServices.getUser(widget.challengeExam.participant1.uid),
                                builder: (context,snapshot){
                                  APIResponse<AppUser> apiResponse = snapshot.data;

                                  if(!snapshot.hasError && apiResponse != null) {
                                    AppUser _user = apiResponse.data;

                                    if( _user!= null) {
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              ClipOval(child: CachedNetworkImage(imageUrl: _user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,width: 35,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
                                              SizedBox(width: 7,),
                                              if(widget.challengeExam.participant1.gotNumber > widget.challengeExam.participant2.gotNumber) SvgPicture.asset(AppSvg.getPath("trophy"),height: 18,fit: BoxFit.fitHeight,),
                                            ],
                                          ),
                                          SizedBox(width: 10,),
                                          Text(_user.name,softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
                                        ],
                                      );
                                    }else{
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,)),
                                          SizedBox(width: 10,),
                                          Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
                                        ],
                                      );
                                    }
                                  }else{
                                    return Shimmer.fromColors(
                                      baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
                                      highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,)),
                                          SizedBox(width: 10,),
                                          Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
                                        ],
                                      ),
                                    );
                                  }
                                },
                              ),
                              SizedBox(height: 10,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(CupertinoIcons.checkmark_alt_circle_fill,size: 20,color: Color(0xFF37C282),),
                                      SizedBox(width: 5,),
                                      Text("Correct: ${widget.challengeExam.participant1.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(CupertinoIcons.clear_circled_solid,size: 20,color: Color(0xFFF15858),),
                                      SizedBox(width: 5,),
                                      Text("Incorrect: ${ widget.challengeExam.participant1.totalAnswered-widget.challengeExam.participant1.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(CupertinoIcons.exclamationmark_circle_fill,size: 20,color: Color(0xFF0B80A8),),
                                      SizedBox(width: 5,),
                                      Text("Skipped: ${ widget.challengeExam.questionList.length-widget.challengeExam.participant1.totalAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset(SubjectIcon.getPath(widget.challengeExam.subject),height: 50,width: 50,),
                            Text(widget.challengeExam.subject,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 10,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                            SizedBox(height: 2,),
                            Text(widget.challengeExam.chapters.toString(),style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 8,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                            SizedBox(height: 2,),
                            Text(widget.challengeExam.level.name,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 8,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                          ],
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              StreamBuilder(
                                stream: UserServices.getUser(widget.challengeExam.participant2.uid),
                                builder: (context,snapshot){
                                  APIResponse<AppUser> apiResponse = snapshot.data;

                                  if(!snapshot.hasError && apiResponse != null) {
                                    AppUser _user = apiResponse.data;

                                    if( _user!= null) {
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              if(widget.challengeExam.participant1.gotNumber < widget.challengeExam.participant2.gotNumber) SvgPicture.asset(AppSvg.getPath("trophy"),height: 18,fit: BoxFit.fitHeight,),
                                              SizedBox(width: 7,),
                                              ClipOval(child: CachedNetworkImage(imageUrl: _user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,width: 35,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
                                            ],
                                          ),
                                          SizedBox(width: 10,),
                                          Text(_user.name,softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
                                        ],
                                      );
                                    }else{
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,)),
                                          SizedBox(width: 10,),
                                          Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
                                        ],
                                      );
                                    }
                                  }else{
                                    return Shimmer.fromColors(
                                      baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
                                      highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,)),
                                          SizedBox(width: 10,),
                                          Text("User name",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)
                                        ],
                                      ),
                                    );
                                  }
                                },
                              ),
                              SizedBox(height: 10,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text("Correct: ${widget.challengeExam.participant2.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                                      SizedBox(width: 5,),
                                      Icon(CupertinoIcons.checkmark_alt_circle_fill,size: 20,color: Color(0xFF37C282),),
                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text("Incorrect: ${ widget.challengeExam.participant2.totalAnswered-widget.challengeExam.participant2.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                                      SizedBox(width: 5,),
                                      Icon(CupertinoIcons.clear_circled_solid,size: 20,color: Color(0xFFF15858),),
                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text("Skipped: ${ widget.challengeExam.questionList.length-widget.challengeExam.participant2.totalAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                                      SizedBox(width: 5,),
                                      Icon(CupertinoIcons.exclamationmark_circle_fill,size: 20,color: Color(0xFF0B80A8),),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
          );
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        margin: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor,
          borderRadius: BorderRadius.circular(7),
          boxShadow: themeProvider.themeColor().smallShadow
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: StreamBuilder(
                    stream: widget.challengeExam.participant1.uid == CurrentUserProvider().getUser().uid? UserServices.getUser(widget.challengeExam.participant2.uid) : UserServices.getUser(widget.challengeExam.participant1.uid),
                    builder: (context,snapshot){
                      APIResponse<AppUser> apiResponse = snapshot.data;

                      if(!snapshot.hasError && apiResponse != null) {
                        AppUser _user = apiResponse.data;

                        if( _user!= null) {
                          return Row(
                            children: [
                              ClipOval(child: CachedNetworkImage(imageUrl: _user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,width: 35,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
                              SizedBox(width: 10,),
                              Text(_user.name,softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(fontSize: 15),)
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
                ),

                Builder(
                    builder: (context){
                      if(CurrentUserProvider().getUser().uid == widget.challengeExam.participant1.uid){

                        if(!widget.challengeExam.participant1.isTaken){
                          return takeExamButton(context);
                        }

                        if(widget.challengeExam.isDenied){
                          return Text("Denied",style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor.withOpacity(.6)));
                        }

                        if(widget.challengeExam.participant2.isTaken){
                          if(widget.challengeExam.participant1.gotNumber > widget.challengeExam.participant2.gotNumber){
                            return Column(
                              children: [
                                Text("You ",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500),),
                                Text("Won 👍", style: TextStyle(fontSize: 14,color: Colors.green,fontWeight: FontWeight.w700)),
                              ],
                            );
                          }else if(widget.challengeExam.participant1.gotNumber < widget.challengeExam.participant2.gotNumber){
                            return  Column(
                              children: [
                                Text("You ",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500),),
                                Text("Lose 👎", style: TextStyle(fontSize: 14,color: Colors.red,fontWeight: FontWeight.w700)),
                              ],
                            );
                          }else{
                            return Column(
                              children: [
                                Text("You ",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500),),
                                Text("Drawn", style: TextStyle(fontSize: 14,fontWeight: FontWeight.w700)),
                              ],
                            );
                          }
                        }else{
                          return Text("Pending",style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor.withOpacity(.6)));
                        }

                      }else{

                        if(widget.challengeExam.isDenied){
                          return Text("Denied",style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor.withOpacity(.6)));
                        }

                        if(widget.challengeExam.isAccepted){
                          if(!widget.challengeExam.participant2.isTaken){
                            return takeExamButton(context);
                          }


                          if(widget.challengeExam.participant1.isTaken){
                            if(widget.challengeExam.participant2.gotNumber > widget.challengeExam.participant1.gotNumber){
                              return Column(
                                children: [
                                  Text("You ",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500),),
                                  Text("Won 👍", style: TextStyle(fontSize: 14,color:Colors.green,fontWeight: FontWeight.w700)),
                                ],
                              );
                            }else if(widget.challengeExam.participant2.gotNumber < widget.challengeExam.participant1.gotNumber){
                              return  Column(
                                children: [
                                  Text("You ",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500),),
                                  Text("Lose 👎", style: TextStyle(fontSize: 14,color: Colors.red,fontWeight: FontWeight.w700)),
                                ],
                              );
                            }else{
                              return Column(
                                children: [
                                  Text("You ",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w500),),
                                  Text("Drawn", style: TextStyle(fontSize: 14,fontWeight: FontWeight.w700)),
                                ],
                              );
                            }

                          }else{
                            return Text("Pending",style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor.withOpacity(.6)));
                          }
                        }else{
                          return Row(
                            children: [
                              CancelWidget(onTap: (){
                                ChallengeExamServices.challengeDenied(widget.challengeExam.id);
                              },size: 30,gradient: AppGradient.getColorGradient("red"),),
                              SizedBox(width: 7,),
                              AcceptWidget(onTap: (){
                                Navigator.of(context).pushNamed(ChallengeExamPage.routeName,arguments: widget.challengeExam);
                              },size: 30,)
                            ],
                          );
                        }
                      }
                    }
                )
              ],
            ),
            Divider(),
            Text("${widget.challengeExam.subject} | ${widget.challengeExam.level.name} | Chap: ${widget.challengeExam.chapters}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(fontSize: 13,color: themeProvider.themeColor().textColor.withOpacity(.6)),),
          ],
        ),
      ),
    );
  }

  takeExamButton(context){
    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(ChallengeExamPage.routeName,arguments: widget.challengeExam);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5,vertical: 3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          gradient: AppGradient.getColorGradient("default"),
        ),
        child: Text("Take Test ➻",style: TextStyle(fontSize: 11,color: Colors.white),),
      ),
    );
  }
}
