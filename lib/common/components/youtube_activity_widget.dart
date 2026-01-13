import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_player_page.dart';

class YoutubeActivityWidget extends StatelessWidget {
  const YoutubeActivityWidget({
    Key key,
    @required this.youtubeVideo,
    @required this.themeProvider,
  }) : super(key: key);

  final YoutubeVideo youtubeVideo;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(YoutubePlayerPage.routeName,arguments: youtubeVideo);
      },
      child: Container(
        width: 200,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 150*(9/16),
              width: 150,
              child: Stack(
                children: [
                  Container(
                    height: 150*(9/16),
                    width: 150,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: CachedNetworkImage(imageUrl: "https://img.youtube.com/vi/${youtubeVideo.videoId.trim()}/sddefault.jpg",placeholder: (context,url) => VideoCardShimmer(),fit: BoxFit.cover,errorWidget: (context,url,error) => SvgPicture.asset(AppSvg.getPath("logo")) ,),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                        height: 30,
                        width: 30,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: themeProvider.themeColor().cardColor,
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(AppSvg.getPath("play-icon"))
                    ),
                  )
                ],
              ),
            ),
            SizedBox(width: 10,),
            Expanded(child: Text(youtubeVideo.title,style: TextStyle(fontSize: 13),textAlign: TextAlign.start,softWrap: true,maxLines: 4,overflow: TextOverflow.ellipsis,))
          ],
        ),
      ),
    );
  }
}