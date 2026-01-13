import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/video_error_card.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/video_player_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/video.dart';
import 'package:prottoy/models/vimeo_video.dart';
import 'package:prottoy/screens/Courses/video_player/video_player_page.dart';
import 'package:prottoy/services/college_admission_course_services.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:prottoy/services/vimeo_api_services.dart';
import 'package:provider/provider.dart';

class CollegeAdmissionCourseOutlineTab extends StatefulWidget {

  final SubjectCourse subject;

  CollegeAdmissionCourseOutlineTab({@required this.subject});

  @override
  _CollegeAdmissionCourseOutlineTabState createState() => _CollegeAdmissionCourseOutlineTabState();
}

class _CollegeAdmissionCourseOutlineTabState extends State<CollegeAdmissionCourseOutlineTab> with AutomaticKeepAliveClientMixin {
  
  ThemeProvider themeProvider;
  
  @override
  Widget build(BuildContext context) {
    super.build(context);
    // print(widget.arguments.chapter.name);

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: StreamBuilder(
          stream: CollegeAdmissionCourseServices.getCollegeAdmissionOutline(widget.subject),
          builder: (context,snapshot){
            APIResponse<Outline> apiResponse = snapshot.data;

            if(!snapshot.hasError && apiResponse != null) {
              Outline outline = apiResponse.data;

              if(outline != null){
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //get video
                      Container(
                        width: (MediaQuery.of(context).size.width-20),
                        height: (MediaQuery.of(context).size.width-20)*(9/16),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: StreamBuilder(
                          stream: CourseServices.getVideo(outline.videoId.trim()),
                          builder: (context,streamSnapshot){

                            APIResponse<Video> apiResponse = streamSnapshot.data;

                            if(!streamSnapshot.hasError && apiResponse != null) {
                              Video video = apiResponse.data;

                              if( video!= null){

                                //get video from vimeo
                                return FutureBuilder(
                                  future: VimeoApiServices.getVideo(video.vimeoId.trim()),
                                  builder: (context,futureSnapshot){
                                    APIResponse<VimeoVideo> apiResponse = futureSnapshot.data;

                                    if(!streamSnapshot.hasError && apiResponse != null) {
                                      VimeoVideo vimeoVideo = apiResponse.data;

                                      if(vimeoVideo != null) {
                                        return InkWell(
                                          onTap: (){
                                            Navigator.of(context).pushNamed(VideoPlayerPage.routeName,arguments: VideoPlayerArguments(video:video,vimeoVideo:vimeoVideo));
                                          },
                                          child: Stack(
                                            children: [
                                              CachedNetworkImage(

                                                placeholder: (context, url) =>VideoCardShimmer(),
                                                errorWidget: (context, url, error) =>
                                                    SvgPicture.asset(
                                                      'assets/svgs/logo.svg',
                                                      fit: BoxFit.scaleDown,),
                                                imageUrl: vimeoVideo.thumbnailUrl,
                                                fit: BoxFit.cover,
                                                width: MediaQuery.of(context).size.width-20,
                                                height: (MediaQuery.of(context).size.width-20)*(9/16),
                                              ),
                                              Center(
                                                child: Container(
                                                  height: 55,
                                                  width: 55,
                                                  padding: EdgeInsets.all(13),
                                                  decoration: BoxDecoration(
                                                    color: themeProvider.themeColor().cardColor,
                                                    shape: BoxShape.circle
                                                  ),
                                                  child: FittedBox(child: SvgPicture.asset(AppSvg.getPath("play-icon"),)))),
                                              Positioned(
                                                right:10,
                                                bottom:5,
                                                child: Text("${(vimeoVideo.duration/60).round()}:${vimeoVideo.duration%60<10?"0"+(vimeoVideo.duration%60).toString():vimeoVideo.duration%60}",style:TextStyle(color:AppColor.green,fontSize: 13,fontWeight: FontWeight.w500),),
                                              )
                                            ],
                                          ),
                                        );
                                      }else{
                                        return VideoErrorCard();
                                      }
                                    }else{
                                      return VideoCardShimmer();
                                    }
                                  },
                                );
                              }else{
                                return VideoErrorCard();
                              }
                            }else{
                              return VideoCardShimmer();
                            }
                          },
                        ),
                      ),
                      SizedBox(height: 15,),
                      Text(outline.description,style: TextStyle(fontSize: 16),),
                    ],
                  ),
                );
              }else{
                return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                        SizedBox(height: 10,),
                        Text("",style: TextStyle(fontSize: 16),),
                        SizedBox(height: 150,),
                      ],
                    )
                );
              }

            }else{
              return VideoCardShimmer();
            }
          },
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;

}
