import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/comment_reply.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timeago/timeago.dart' as timeago;

// ignore: must_be_immutable
class CommentReplyWidget extends StatefulWidget {

  final CommentReply reply;

  CommentReplyWidget({@required this.reply});

  @override
  _CommentReplyWidgetState createState() => _CommentReplyWidgetState();
}

class _CommentReplyWidgetState extends State<CommentReplyWidget> {
  ThemeProvider themeProvider;


  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return  Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(vertical:5),
      decoration: BoxDecoration(
        color: themeProvider.themeColor().cardColor.withOpacity(.5),
        borderRadius: BorderRadius.circular(10),
        boxShadow: themeProvider.themeColor().smallShadow
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          StreamBuilder(
            stream: UserServices.getUser(widget.reply.uid),
            builder: (context,snapshot){
              APIResponse<AppUser> apiResponse = snapshot.data;

              if(!snapshot.hasError && apiResponse != null) {
                AppUser user = apiResponse.data;

                if( user!= null) {
                  return Row(
                    children: [
                      ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 30,width: 30,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile"),height: 30,fit: BoxFit.fitHeight) ,),),
                      SizedBox(width: 10,),
                      Text(user.name,style: TextStyle(fontSize: 14),)
                    ],
                  );
                }else{
                  return Row(
                    children: [
                      ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 30,fit: BoxFit.fitHeight,)),
                      SizedBox(width: 10,),
                      Text("User name",style: TextStyle(fontSize: 14),)
                    ],
                  );
                }
              }else{
                return Shimmer.fromColors(
                  baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
                  highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
                  child: Row(
                    children: [
                      ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 30,fit: BoxFit.fitHeight,)),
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
            child: widget.reply.type == "text" ? Padding(
              padding: const EdgeInsets.symmetric(horizontal:8.0),
              child: Linkify(
                onOpen: (link) async {
                  if (await canLaunch(link.url)) {
                    await launch(link.url);
                  } /*else {
                      throw 'Could not launch $link';
                    }*/
                },
                text:widget.reply.data,style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),),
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
                              imageUrl: widget.reply.data,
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
                  imageUrl: widget.reply.data,
                  width: double.infinity,
                  fit: BoxFit.cover,

                ),
              ),
            ),
          ),
          Text(timeago.format(widget.reply.timestamp),style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }
}
