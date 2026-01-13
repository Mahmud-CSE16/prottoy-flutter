import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_player_page.dart';
import 'package:provider/provider.dart';

class HomeYoutubeActivityWidget extends StatelessWidget {
  HomeYoutubeActivityWidget({
    Key key,
    @required this.youtubeActivity,
  }) : super(key: key);

  final YoutubeVideo youtubeActivity;

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(YoutubePlayerPage.routeName,arguments: youtubeActivity);
      },
      child: Container(
        width: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200*(9/16),
              width: 200,
              child: Stack(
                children: [
                  Container(
                    height: 200*(9/16),
                    width: 200,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: CachedNetworkImage(imageUrl: "https://img.youtube.com/vi/${youtubeActivity.videoId.trim()}/sddefault.jpg",placeholder: (context,url) => VideoCardShimmer(),fit: BoxFit.cover,errorWidget: (context,url,error) => SvgPicture.asset(AppSvg.getPath("logo")) ,),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                        height: 35,
                        width: 35,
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
            SizedBox(height: 5,),
            Text(youtubeActivity.title,style: TextStyle(fontSize: 12),softWrap: true,maxLines: 2,overflow: TextOverflow.ellipsis,)
          ],
        ),
      ),
    );
  }
}