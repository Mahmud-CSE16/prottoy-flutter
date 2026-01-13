// import 'package:animations/animations.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:prottoy/common/commons.dart';
// import 'package:prottoy/common/components/ask_question_widget.dart';
// import 'package:prottoy/common/components/components.dart';
// import 'package:prottoy/common/providers/providers.dart';
// import 'package:prottoy/models/api_response.dart';
// import 'package:prottoy/models/ask_question.dart';
// import 'package:prottoy/screens/Main/AskQuestion/Dialogs/create_question_dialog.dart';
// import 'package:prottoy/screens/Main/AskQuestion/live_chat_page.dart';
// import 'package:prottoy/services/ask_question_services.dart';
// import 'package:provider/provider.dart';
//
//
// class AskQuestionSingleUserPage extends StatefulWidget {
//
//   static const String routeName = "AskQuestionSingleUserPage";
//
//   @override
//   _AskQuestionSingleUserPageState createState() => _AskQuestionSingleUserPageState();
// }
//
// class _AskQuestionSingleUserPageState extends State<AskQuestionSingleUserPage> {
//
//   ThemeProvider themeProvider;
//
//   @override
//   void initState() {
//     super.initState();
//
//     //AskQuestionServices.updateAskQuestionSeenAt();
//   }
//
//   @override
//   void dispose() {
//     AskQuestionServices.updateResultAskQuestionSeenAt();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     themeProvider = Provider.of<ThemeProvider>(context);
//
//     return Scaffold(
//       floatingActionButton: InkWell(
//         onTap: (){
//           showModal(
//             context: context,
//             configuration: FadeScaleTransitionConfiguration(barrierDismissible: false),
//             builder: (context) => CreateQuestionDialog(),
//           );
//         },
//         child: Container(
//           margin: EdgeInsets.only(right: 10,bottom: 7),
//           child: ShaderMask(
//               shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
//               child: SvgPicture.asset(BottomNavItemIcon.getPath("Ask"),height: 45,width: 45,)
//           )
//         ),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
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
//                 Positioned(
//                   top: 35,
//                   right: 15,
//                   child: InkWell(
//                     onTap: (){
//                       Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LiveChatPage()));
//                     },
//                     child: Icon(Icons.mark_chat_read_rounded , size: 35, color: themeProvider.themeColor().defaultColor,)
//                   ),
//                 )
//               ],
//             ),
//           ),
//           Expanded(child: AskQuestionScreenWidget())
//         ],
//       ),
//     );
//   }
// }
//
//
//
// class AskQuestionScreenWidget extends StatefulWidget {
//   @override
//   _AskQuestionScreenWidgetState createState() => _AskQuestionScreenWidgetState();
// }
//
// class _AskQuestionScreenWidgetState extends State<AskQuestionScreenWidget> {
//
//   ThemeProvider themeProvider;
//
//   int limit = 10;
//
//   @override
//   Widget build(BuildContext context) {
//
//     themeProvider = Provider.of<ThemeProvider>(context);
//
//     return StreamBuilder(
//       stream: AskQuestionServices.getAskQuestions(limit: limit),
//       builder: (context,snapshot){
//
//         APIResponse<List<AskQuestion>> apiResponse = snapshot.data;
//
//         if(!snapshot.hasError && apiResponse != null) {
//           List<AskQuestion> askQuestions = apiResponse.data;
//
//           if(askQuestions!=null && askQuestions.isNotEmpty){
//
//             return ListView.separated(
//               padding: EdgeInsets.only(left: 15,right: 15,bottom: 80,top: 10),
//               separatorBuilder: (context,index)=>SizedBox(height: 15,),
//               itemCount: askQuestions.length,
//               itemBuilder: (context,index){
//
//                 WidgetsBinding.instance.addPostFrameCallback((_){
//
//                   if(limit<=askQuestions.length && index==(limit-1)){
//                     if(mounted){
//                       setState(() {
//                         print(limit);
//                         limit+=10;
//                       });
//                     }
//                   }
//
//                 });
//
//                 return AskQuestionWidget(askQuestion: askQuestions[index], themeProvider: themeProvider);
//               },
//             );
//
//           }else{
//             return Center(child: Text("Ask Anything\n(Tap on bottom button ➘)",textAlign: TextAlign.center,),);
//           }
//
//         }else{
//           return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
//         }
//       },
//     );
//   }
// }
