import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/user_daily.dart';

class TimeSpendWidget extends StatelessWidget {
  const TimeSpendWidget({
    Key key,
    @required this.timeSpend,
    this.color = const Color(0xFF075E54)
  }) : super(key: key);

  final TimeSpend timeSpend;
  final Color color;

  @override
  Widget build(BuildContext context) {

    DateFormat timeFormat = new DateFormat("hh:mm:ss aa");
    String startAt = timeFormat.format(timeSpend.startAt);
    String endAt = timeFormat.format(timeSpend.endAt);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7,vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(.2),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Expanded(child: Text(startAt,style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),)),
          Expanded(child: Text(endAt,style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),)),
          Expanded(child: Text(secondToString(timeSpend.endAt.difference(timeSpend.startAt).inSeconds),style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),)),
        ],
      ),
    );
  }
}