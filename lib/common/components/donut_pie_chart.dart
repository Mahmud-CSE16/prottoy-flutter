import 'package:flutter/material.dart';
import 'package:charts_flutter/flutter.dart' as charts;
import 'package:prottoy/common/providers/providers.dart';

// ignore: must_be_immutable
class DonutPieChart extends StatelessWidget {

  final int correctAns;
  final int wrongAns;
  final int totalQuestion;
  final ThemeProvider themeProvider;

  List<charts.Series> seriesList;
  bool animate = true;

  DonutPieChart({@required this.themeProvider,@required this.correctAns,@required this.wrongAns, @required this.totalQuestion});


  @override
  Widget build(BuildContext context) {
    seriesList = _createSampleData(themeProvider);
    return new charts.PieChart(
      seriesList,
      animate: animate,
      defaultRenderer: new charts.ArcRendererConfig(arcWidth: 90,strokeWidthPx: 0.01,arcRendererDecorators: [new charts.ArcLabelDecorator()]),
      layoutConfig: charts.LayoutConfig(
        leftMarginSpec: charts.MarginSpec.fixedPixel(0),
        topMarginSpec: charts.MarginSpec.fixedPixel(0),
        rightMarginSpec: charts.MarginSpec.fixedPixel(0),
        bottomMarginSpec: charts.MarginSpec.fixedPixel(0),
      ),
    );
  }

  /// Create one series with sample hard coded data.
  List<charts.Series<LinearCell, int>> _createSampleData(ThemeProvider themeProvider) {

    final data = [
      new LinearCell(1, correctAns),
      new LinearCell(2, wrongAns),
      new LinearCell(3, totalQuestion-correctAns-wrongAns),
    ];

    return [
      new charts.Series<LinearCell, int>(
        insideLabelStyleAccessorFn: (LinearCell sales,_){
          return charts.TextStyleSpec(fontSize: 12,fontWeight: "500",color: charts.ColorUtil.fromDartColor(Colors.white),);
        },
        id: 'Sales',
        domainFn: (LinearCell sales, _) => sales.serial,
        measureFn: (LinearCell sales, _) => sales.value,
        colorFn: (LinearCell sales, __) {

          switch(sales.serial){
            case 1 :{
              return charts.ColorUtil.fromDartColor(Color(0xFF37C282));
            }
            case 2 :{
              return charts.ColorUtil.fromDartColor(Color(0xFFF15858));
            }
            case 3 :{
              return charts.ColorUtil.fromDartColor(Color(0xFF0B80A8));
            }
            default:{
              return charts.ColorUtil.fromDartColor(Color(0xFF34D87B));
            }
          }
        },
        //areaColorFn: (_, __) => charts.ColorUtil.fromDartColor(Color(0xFF34D87B).withOpacity(.2)),
        data: data,
        outsideLabelStyleAccessorFn: (_,__){
          return charts.TextStyleSpec(color: charts.ColorUtil.fromDartColor(themeProvider.themeColor().textColor));
        },
        labelAccessorFn: (LinearCell accuracies, _){

          switch(accuracies.serial){
            case 1 :{
              return "${((accuracies.value/totalQuestion)*100).toStringAsFixed(2)}%";
            }
            case 2 :{
              return "${((accuracies.value/totalQuestion)*100).toStringAsFixed(2)}%";
            }
            case 3 :{
              return "${((accuracies.value/totalQuestion)*100).toStringAsFixed(2)}%";
            }
            default:{
              return "";
            }
          }
        },
      )
    ];
  }
}

/// Sample linear data type.
class LinearCell {
  final int serial;
  final int value;

  LinearCell(this.serial, this.value);
}
