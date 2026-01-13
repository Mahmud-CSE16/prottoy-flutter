import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/ask_question.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timeago/timeago.dart' as timeago;



class MessageItem extends StatefulWidget {

  final QuestionReply message;
  final int index;


  MessageItem({this.message, this.index});

  @override
  _MessageItemState createState() => _MessageItemState();
}

class _MessageItemState extends State<MessageItem> with AutomaticKeepAliveClientMixin {

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    if(widget.message.type == "um" || widget.message.type=="up"){
      return Align(
        alignment: Alignment.centerRight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: EdgeInsets.only(top: 10),
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*.75),
              padding: EdgeInsets.all(7.0),
              decoration: BoxDecoration(
                color: themeProvider.themeColor().defaultColor.withOpacity(.2),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12),bottomLeft: Radius.circular(12),bottomRight: Radius.circular(3)),
              ),
              clipBehavior: Clip.hardEdge,
              child: widget.message.type == "um" ? Padding(
                padding: const EdgeInsets.symmetric(horizontal:8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Linkify(
                      onOpen: (link) async {
                        if (await canLaunch(link.url)) {
                          await launch(link.url);
                        } /*else {
                          throw 'Could not launch $link';
                        }*/
                      },
                      text:widget.message.data,style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),),

                  ],
                ),
              )
                  :
              InkWell(
                onTap: (){
                  showModal(
                      context: context,
                      builder: (context)=>ImageZoomDialog(imageUrl: widget.message.data,)
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CachedNetworkImage(

                      placeholder: (context,url)=>Container(
                        child: Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
                          ),
                        ),
                        width: double.infinity,
                      ),
                      errorWidget: (context, url, error)=>SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.cover,),
                      imageUrl: widget.message.data,
                      width: double.infinity,
                      fit: BoxFit.cover,

                    ),
                  ],
                ),
              ),
            ),
            Text(timeago.format(widget.message.dateTime),style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400)),
          ],
        ),
      );
    }else{
      return Align(
        alignment: Alignment.centerLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(top: 5),
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*.75),
              padding: EdgeInsets.all(7.0),
              decoration: BoxDecoration(
                color: themeProvider.themeColor().defaultColor.withOpacity(.2),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12),bottomLeft: Radius.circular(3),bottomRight: Radius.circular(12)),
              ),
              clipBehavior: Clip.hardEdge,
              child: widget.message.type == "pm" ? Padding(
                padding: const EdgeInsets.symmetric(horizontal:8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Linkify(
                      onOpen: (link) async {
                        if (await canLaunch(link.url)) {
                          await launch(link.url);
                        } /*else {
                          throw 'Could not launch $link';
                        }*/
                      },
                      text:widget.message.data,style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500),),
                  ],
                ),
              )
                  :
              InkWell(
                onTap: (){
                  showModal(
                      context: context,
                      builder: (context)=>ImageZoomDialog(imageUrl: widget.message.data,)
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CachedNetworkImage(

                      placeholder: (context,url)=>Container(
                        child: Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(AppColor.defaultColor),
                          ),
                        ),
                        width: double.infinity,
                      ),
                      errorWidget: (context, url, error)=>SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.cover,),
                      imageUrl: widget.message.data,
                      width: double.infinity,
                      fit: BoxFit.cover,

                    ),
                  ],
                ),
              ),
            ),
            Text(timeago.format(widget.message.dateTime),style: TextStyle(fontSize: 11,fontWeight: FontWeight.w400),)
          ],
        ),
      );
    }

  }

  @override
  bool get wantKeepAlive => true;
}



class ImageZoomDialog extends StatelessWidget {
  const ImageZoomDialog({
    Key key,
    @required this.imageUrl,
  }) : super(key: key);

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      child: Dialog(
        child: Container(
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
            imageUrl: imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,

          ),
        ),
      ),
    );
  }
}
