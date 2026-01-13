import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/home_youtube_activity_widget.dart';
import 'package:prottoy/common/components/right_arrow_widget.dart';
import 'package:prottoy/common/components/subject_widget.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/constants.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/common/youtube_api/youtube_api.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/arguments/youtube_playlist_arguments.dart';
import 'package:prottoy/models/college_admission_course.dart';
import 'package:prottoy/models/subject.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/college_admission_course_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/course_details_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_playlist_page.dart';
import 'package:prottoy/services/college_admission_course_services.dart';

class CACourseSection extends StatelessWidget {
  const CACourseSection({
    Key key,
    @required this.themeProvider,
  }) : super(key: key);

  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StreamBuilder(
          stream: CollegeAdmissionCourseServices.getCollegeAdmissionCourseSubjects(),
          builder: (context,snapshot){

            APIResponse<List<CollegeAdmissionCourse>> apiResponse = snapshot.data;

            if(!snapshot.hasError && apiResponse != null) {
              List<CollegeAdmissionCourse> subjects = apiResponse.data;

              if(subjects != null) {
                return Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runAlignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 17,
                  children: subjects.map((subject) => SubjectWidget(name: subject.name,iconPath: SubjectIcon.getPath(subject.name),
                      onTab: (){
                        if(isCourseSubscribed(SubjectCourse(id: subject.id,level: "CollegeAdmission",name: subject.name))){
                          Navigator.of(context).pushNamed(CollegeAdmissionCoursePage.routeName,arguments: subject);
                        }else{
                          Navigator.of(context).pushNamed(CourseDetailsPage.routeName,arguments: "CollegeAdmission");
                          // Navigator.of(context).pushNamed(CourseChaptersPage.routeName,arguments: subject);
                        }
                      },
                      themeProvider: themeProvider)).toList(),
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
            } else{
              return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
            }
          },
        ),
        SizedBox(height: 30,),
        Column(
          children: [
            InkWell(
              onTap: (){
                Navigator.pushNamed(context, YoutubePlaylistPage.routeName,arguments: YoutubePlaylistArguments(playListTitle: "College Admission Course Specials",playListId: "PLRodLxZ-JRYHlSslsYUfqOEHOkczjW9Mo"));
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: Text("College Admission Course Specials",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w600),)),
                  RightArrowWidget(),
                ],
              ),
            ),
            SizedBox(height: 10,),
            FutureBuilder(
              future: YTAPIV3("AIzaSyCpY7S_LIOb1hJVqEvIC39quADmyL3ii68", maxResults: 5).getPlaylistItems("PLRodLxZ-JRYHlSslsYUfqOEHOkczjW9Mo"),
              builder: (context,snapshot){

                List<YT_API> ytResult = snapshot.data;

                if(ytResult != null && ytResult.isNotEmpty) {

                  return  Container(
                    height: 200*(9/16)+45,
                    child: ListView.separated(
                      separatorBuilder: (context,index)=>SizedBox(width: 10,),
                      scrollDirection: Axis.horizontal,
                      itemCount: ytResult.length,
                      itemBuilder: (context,index){
                        return HomeYoutubeActivityWidget(youtubeActivity: YoutubeVideo(date: null,title: ytResult[index].title,description: ytResult[index].description,videoId: ytResult[index].videoId),);
                      },
                    ),
                  );

                }

                return SizedBox();
              },
            ),
          ],
        ),
      ],
    );
  }
}