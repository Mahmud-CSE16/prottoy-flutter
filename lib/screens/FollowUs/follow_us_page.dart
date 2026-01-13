import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class FollowUsPage extends StatefulWidget {
  static const String routeName = "follow_us_page";

  final CourseArguments arguments;

  const FollowUsPage({Key key, this.arguments}) : super(key: key);

  @override
  _FollowUsPageState createState() => _FollowUsPageState();
}

class _FollowUsPageState extends State<FollowUsPage> {
  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);



    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 75,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LeftArrowWidget(
                            gradient: AppGradient.getColorGradient("default"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Follow Us", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10,),
                    Text("Facebook",style: TextStyle(fontSize: 17,color: themeProvider.themeColor().textColor.withOpacity(.6),fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    FollowUsWidget(
                      themeProvider: themeProvider,
                      onTap:  () async{
                        const url = 'https://www.facebook.com/prottoy.com.bd';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      iconPath: AppSvg.getPath("facebook"),
                      title: "Facebook Page",
                      description: "Stay connected with our official facebook page",
                    ),
                    SizedBox(height: 10,),
                    FollowUsWidget(
                      themeProvider: themeProvider,
                      onTap: () async{
                        const url = 'https://www.facebook.com/groups/255209352252874';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      iconPath: AppSvg.getPath("facebook"),
                      title: "Facebook Group",
                      description: "Stay connected with our facebook group",
                    ),
                    SizedBox(height: 10,),
                    FollowUsWidget(
                      themeProvider: themeProvider,
                      onTap: () async{
                        const url = 'https://www.facebook.com/groups/prottoypathshala';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      iconPath: AppSvg.getPath("facebook"),
                      title: "HSC & Admission Helpline",
                      description: "Stay connected with our problem solving group",
                    ),
                    SizedBox(height: 20,),
                    Text("Youtube",style: TextStyle(fontSize: 17,color: themeProvider.themeColor().textColor.withOpacity(.6),fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    FollowUsWidget(
                      themeProvider: themeProvider,
                      onTap: () async{
                        const url = 'https://www.youtube.com/channel/UCCWGGrud9kDnF9U73frAK5g';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      iconPath: AppSvg.getPath("youtube"),
                      title: "Youtube",
                      description: "Please subscribe our youtube channel and stay with us.",
                    ),
                    SizedBox(height: 20,),
                    Text("Instagram",style: TextStyle(fontSize: 17,color: themeProvider.themeColor().textColor.withOpacity(.6),fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    FollowUsWidget(
                      themeProvider: themeProvider,
                      onTap: () async{
                        // const url = 'mailto:info@prottoy.com.bd';
                        // if (await canLaunch(url)) {
                        //   await launch(url);
                        // }
                      },
                      iconPath: AppSvg.getPath("instagram"),
                      title: "Instagram",
                      description: "Stay connected with Instagram.",
                    ),
                    SizedBox(height: 20,),
                    Text("LinkedIn",style: TextStyle(fontSize: 17,color: themeProvider.themeColor().textColor.withOpacity(.6),fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    FollowUsWidget(
                      themeProvider: themeProvider,
                      onTap: () async{
                        const url = 'https://www.linkedin.com/company/68004889/admin/';
                        if (await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      iconPath: AppSvg.getPath("linkedin"),
                      title: "LinkedIn",
                      description: "Stay connected with our official LinkedIn page.",
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class FollowUsWidget extends StatelessWidget {
  const FollowUsWidget({
    Key key,
    @required this.themeProvider,
    @required this.onTap,
    @required this.title,
    @required this.description,
    @required this.iconPath,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final Function onTap;
  final String title;
  final String description;
  final String iconPath;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 13,vertical: 10),
        decoration: BoxDecoration(
          color: AppColor.defaultColor.withOpacity(.4),
          gradient: AppGradient.getColorGradient("default"),
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          children: [
            SvgPicture.asset(iconPath,width: 40,),
            SizedBox(width: 10,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),),
                  SizedBox(height: 5,),
                  Text(description,style: TextStyle(fontSize: 13),),
                ],
              ),
            ),
            SizedBox(width: 10,),
            RightArrowWidget()
          ],
        ),
      ),
    );
  }
}
