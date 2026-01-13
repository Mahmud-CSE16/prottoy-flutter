import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubePlayerPage extends StatefulWidget {
  static const String routeName = "YoutubePlayerPage";

  final YoutubeVideo youtubeActivity;

  YoutubePlayerPage({@required this.youtubeActivity});

  @override
  _YoutubePlayerPageState createState() => _YoutubePlayerPageState();
}

class _YoutubePlayerPageState extends State<YoutubePlayerPage> {

  YoutubePlayerController _controller;
  ThemeProvider themeProvider;
  bool isPlayerReady=false;

  @override
  void initState() {
    super.initState();
    _controller =YoutubePlayerController(
      initialVideoId: widget.youtubeActivity.videoId.trim(),
      flags: YoutubePlayerFlags(
        hideThumbnail: false,
        autoPlay: true,
        mute: false,
      ),
    );

  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);


    return Scaffold(
      body: SafeArea(
        child: YoutubePlayerBuilder(
            player: YoutubePlayer(
              controller: _controller,
              thumbnail: isPlayerReady? SizedBox():null,
              onReady: (){
                  Future.delayed(Duration(seconds: 5)).then((value) {
                    setState(() {
                      isPlayerReady = true;
                    });
                  });
              },
            ),
            builder: (context, player){
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // some widgets
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 2),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: player
                  ),
                  SizedBox(height: 10,),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 15),child: Text(widget.youtubeActivity.title,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),)),
                          Divider(height: 20,),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Linkify(
                              onOpen: (link) async {
                                if (await canLaunch(link.url)) {
                                  await launch(link.url);
                                } /*else {
                      throw 'Could not launch $link';
                    }*/
                              },
                              text:widget.youtubeActivity.description,textAlign: TextAlign.justify,style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),),
                          ),
                          SizedBox(height: 40,),
                          Center(
                            child: SizedBox(width:170,child: DefaultButton(buttonText: "Go to Youtube",rightIconPath: AppSvg.getPath("youtube"),
                                onPressed: () async{
                                  String url = "https://www.youtube.com/watch?v=${widget.youtubeActivity.videoId}";
                                  if (await canLaunch(url)) {
                                    await launch(url);
                                  }else{
                                    await launch("https://www.youtube.com/channel/UCCWGGrud9kDnF9U73frAK5g");
                                  }
                                },
                              )
                            )
                          ),
                          SizedBox(height: 40,),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
