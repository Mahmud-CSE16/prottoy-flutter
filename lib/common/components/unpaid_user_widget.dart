import 'package:flutter/material.dart';
import 'package:prottoy/common/components/right_arrow_widget.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';

class UnpaidUserWidget extends StatelessWidget {
  const UnpaidUserWidget({
    Key key,
    @required this.themeProvider,
  }) : super(key: key);

  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: (){
          Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
        },
        child: Row(
          children: [
            Text("You are not premium student\nSubscribe now", style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: themeProvider.themeColor().defaultColor),),
            SizedBox(width: 10,),
            RightArrowWidget(size: 22,),
          ],
        )
    );
  }
}
