import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/screens/Main/AskQuestion/ask_question_single_user_page.dart';
import 'package:prottoy/screens/Main/AskQuestion/live_chat_page.dart';
import 'package:provider/provider.dart';

class AskQuestionPage extends StatefulWidget {
  @override
  _AskQuestionPageState createState() => _AskQuestionPageState();
}

class _AskQuestionPageState extends State<AskQuestionPage> with AutomaticKeepAliveClientMixin {

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 150,
            child: Stack(
              children: [
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("chat"),height: 180, fit: BoxFit.fitHeight,),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment:MainAxisAlignment.spaceAround ,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal:40.0,vertical: 20),
                  // child: Text("Stuck on a problem?\nUnknown topic?\n\nDon’t worry. Prottoy got you covered with 24/7 support.\n\nGo ahead!\nAsk Prottoy, Anything, Anytime!!!",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 16,fontWeight: FontWeight.w500),),
                  child: Text("App বা কোর্স সংক্রান্ত যে কোন টেকনিকাল সমস্যার সমাধানের জন্য আমরা পাশে আছি সর্বক্ষণ।",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 16,fontWeight: FontWeight.w500),),
                ),
                Expanded(
                  child: Center(
                    child: FittedBox(
                      child: Container(
                        height: 150,
                        width: 150,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: DefaultButton(
                        buttonText: "Any problem?\nTap Here",
                          onPressed: (){
                            //Navigator.of(context).push(MaterialPageRoute(builder: (context)=>AskQuestionSingleUserPage()));
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LiveChatPage()));
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 70,)
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
