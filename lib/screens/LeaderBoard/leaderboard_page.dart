import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/screens/LeaderBoard/over_all_tab.dart';
import 'package:prottoy/screens/LeaderBoard/previous_month_tab.dart';
import 'package:prottoy/screens/LeaderBoard/this_month_tab.dart';
import 'package:provider/provider.dart';

class LeaderBoardPage extends StatefulWidget {
  static const String routeName = "LeaderBoardPage";
  @override
  _LeaderBoardPageState createState() => _LeaderBoardPageState();
}

class _LeaderBoardPageState extends State<LeaderBoardPage> {

  PageController _pageController = PageController(initialPage: 1);
  int pageIndex = 1;
  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body:Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("leaderboard"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LeftArrowWidget(
                        gradient: AppGradient.getColorGradient("default"),
                        onTap: (){
                          Navigator.of(context).pop();
                        },
                      ),
                      SizedBox(height: 10,),
                      Text("LeaderBoard", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.5), fontSize: 18, fontWeight: FontWeight.w600),)
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: (){
                            _pageController.animateToPage(0, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 500),
                            padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                            decoration: BoxDecoration(
                                color: pageIndex == 0? Colors.grey:Colors.grey.withOpacity(.4),
                                gradient: AppGradient.getColorGradient("default"),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Center(child: Text("Prev Month", style: TextStyle(color: pageIndex == 0? Colors.white: themeProvider.themeColor().textColor, fontSize: 12, fontWeight: FontWeight.w600),)),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      Expanded(
                        child: InkWell(
                          onTap: (){
                            _pageController.animateToPage(1, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 500),
                            padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                            decoration: BoxDecoration(
                                color: pageIndex == 1? Colors.grey:Colors.grey.withOpacity(.4),
                                gradient: AppGradient.getColorGradient("default"),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Center(child: Text("This Month", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: pageIndex == 1? Colors.white:themeProvider.themeColor().textColor, fontSize: 12, fontWeight: FontWeight.w600),)),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      Expanded(
                        child: InkWell(
                          onTap: (){
                            _pageController.animateToPage(2, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 500),
                            padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                            decoration: BoxDecoration(
                                color: pageIndex == 2? Colors.grey:Colors.grey.withOpacity(.4),
                                gradient: AppGradient.getColorGradient("default"),
                                borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(child: Text("Over All", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: pageIndex == 2? Colors.white:themeProvider.themeColor().textColor, fontSize: 12, fontWeight: FontWeight.w600),)),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                    child: Container(
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (value){
                          setState(() {
                            pageIndex = value;
                          });
                        },
                        children: [
                         PreviousMonthTab(),
                         ThisMonthTab(),
                         OverAllTab(),
                        ],
                      ),
                    )
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
