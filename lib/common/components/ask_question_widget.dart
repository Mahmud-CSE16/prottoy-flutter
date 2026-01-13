// import 'package:animations/animations.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_linkify/flutter_linkify.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:intl/intl.dart';
// import 'package:prottoy/common/commons.dart';
// import 'package:prottoy/common/components/video_card_shimmer.dart';
// import 'package:prottoy/common/dialogs/image_zoom_dialog.dart';
// import 'package:prottoy/common/providers/providers.dart';
// import 'package:prottoy/models/ask_question.dart';
// import 'package:prottoy/screens/Main/AskQuestion/Dialogs/markas_question_dialog.dart';
// import 'package:prottoy/screens/Main/AskQuestion/single_ask_question_page.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class AskQuestionWidget extends StatelessWidget {
//   const AskQuestionWidget({
//     Key key,
//     @required this.askQuestion,
//     @required this.themeProvider,
//     this.isReply = true,
//   }) : super(key: key);
//
//   final AskQuestion askQuestion;
//   final ThemeProvider themeProvider;
//   final isReply;
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: (){
//         if(isReply) Navigator.push(context, MaterialPageRoute(builder: (context)=>SingleAskQuestionPage(askQuestion: askQuestion,)));
//       },
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 10,vertical: 7),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           color: themeProvider.themeColor().cardColor
//         ),
//         child: Column(
//           children: [
//             if(askQuestion.questionImg!=null && askQuestion.questionImg.isNotEmpty) InkWell(
//               onTap: (){
//                 showModal(
//                     context: context,
//                     builder: (context)=>ImageZoomDialog(imageUrl: askQuestion.questionImg)
//                 );
//               },
//               child: Container(
//                 constraints: BoxConstraints(maxHeight: 150,minWidth: MediaQuery.of(context).size.width),
//                 clipBehavior: Clip.antiAlias,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8)
//                 ),
//                 child: CachedNetworkImage(imageUrl: askQuestion.questionImg,placeholder: (context,url) => VideoCardShimmer(),fit: BoxFit.fitWidth,errorWidget: (context,url,error) => SvgPicture.asset(AppSvg.getPath("logo")) ,),
//               ),
//             ),
//             const SizedBox(height: 10,),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Linkify(
//                   onOpen: (link) async {
//                     if (await canLaunch(link.url)) {
//                       await launch(link.url);
//                     } /*else {
//                         throw 'Could not launch $link';
//                       }*/
//                   },
//                   text:askQuestion.questionText,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),),
//
//                 SizedBox(height: 5,),
//
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text("Ask at:  ${DateFormat("dd MMM, yyyy hh:mm aa").format(askQuestion.createdAt)}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 9),textAlign: TextAlign.end,softWrap: true,overflow: TextOverflow.ellipsis,),
//                     Text("Updated at:  ${DateFormat("dd MMM, yyyy hh:mm aa").format(askQuestion.updatedAt)}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 9),textAlign: TextAlign.end,softWrap: true,overflow: TextOverflow.ellipsis,),
//                   ],
//                 ),
//                 SizedBox(height: 8,),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Icon(CupertinoIcons.circle_grid_hex_fill,color: themeProvider.themeColor().defaultColor, size: 15,),
//                         SizedBox(width: 5,),
//                         Text("${askQuestion.status}",style: TextStyle(color: themeProvider.themeColor().defaultColor, fontSize: 12),)
//                       ],
//                     ),
//
//                     InkWell(
//                       onTap: (){
//                         showModal(
//                           context: context,
//                           builder: (context)=>MarkAsQuestionDialog(askQuestion: askQuestion,),
//                         );
//                       },
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Icon(Icons.mark_chat_read,color: AppColor.green, size: 15,),
//                           SizedBox(width: 5,),
//                           Text("Mark As",style: TextStyle(color: AppColor.green, fontSize: 12),)
//                         ],
//                       ),
//                     ),
//
//                     if(isReply) Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Icon(Icons.reply_all_rounded,color: themeProvider.themeColor().textColor, size: 15,),
//                         SizedBox(width: 5,),
//                         Text("${askQuestion.replies!=null? "${askQuestion.replies.length} " : "" }Reply",style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 12),),
//                         Builder(
//                           builder: (context){
//
//                             if(askQuestion.status != "Solved" && askQuestion.lastReplyFromSupport != null) {
//
//                               if(askQuestion.userSeenAt!=null && askQuestion.userSeenAt.isAfter(askQuestion.lastReplyFromSupport)) return SizedBox();
//
//                               if (askQuestion.lastReplyFromUser == null || askQuestion.lastReplyFromSupport.isAfter(askQuestion.lastReplyFromUser)) {
//                                 return Padding(
//                                   padding: const EdgeInsets.only(top:5.0,left: 5.0),
//                                   child: SpinKitDoubleBounce(
//                                     size: 10, color: Colors.red,),
//                                 );
//                               }
//                             }
//
//                             return SizedBox();
//
//                           },
//                         )
//                       ],
//                     ),
//
//                   ],
//                 ),
//                 SizedBox(height: 5,),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }