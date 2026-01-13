import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/comment.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Courses/video_player/comment_page.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timeago/timeago.dart' as timeago;

// ignore: must_be_immutable
class CommentWidget extends StatefulWidget {

  final Comment comment;

  CommentWidget({@required this.comment});

  @override
  _CommentWidgetState createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<CommentWidget> {
  ThemeProvider themeProvider;


  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return  Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.symmetric(vertical: 5,horizontal: 5),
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
                      ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,width: 35,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile"),height: 30,fit: BoxFit.fitHeight) ,),),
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
                  FocusScope.of(context).requestFocus(FocusNode());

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
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: (){
                  FocusScope.of(context).requestFocus(FocusNode());
                  Navigator.of(context,rootNavigator: true).pushNamed(CommentPage.routeName,arguments: widget.comment);
                },
                child: Row(
                  children: [
                    Icon(CupertinoIcons.reply,color: themeProvider.themeColor().defaultColor,size: 15,),
                    SizedBox(width: 5,),
                    Text("${widget.comment.replyCount!=0? widget.comment.replyCount:""} Reply",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500),)
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
