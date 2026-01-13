import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/services/pdf_services.dart';

class PDFViewerPage extends StatefulWidget {
  const PDFViewerPage({Key key,@required this.pdfLink,@required this.title}) : super(key: key);

  final String pdfLink;
  final String title;

  @override
  _PDFViewerPageState createState() => _PDFViewerPageState();
}

class _PDFViewerPageState extends State<PDFViewerPage> {
  String localPath;
  File file;

  getFilePath()async{

    final dir = await getApplicationDocumentsDirectory();
    file = File("${dir.path}/${widget.title}.pdf");

    if(await file.exists()){
      setState(() {
        localPath = "${file.path}";
      });
    }else{
      file = await PDFApi.loadNetwork(widget.pdfLink,"${widget.title}.pdf");
      print(file.path);
      setState(() {
        localPath = "${file.path}";
      });
    }
  }
  @override
  void initState() {
    super.initState();
    getFilePath();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.defaultColor,
        iconTheme: IconTheme.of(context).copyWith(color: Colors.white),
        title: Text(widget.title,style: TextStyle(color: Colors.white,fontSize: 17),),
        // actions: [
        //   SizedBox(width: 30,)
        // ],
      ),
      backgroundColor: Colors.black,
      body: localPath != null ? PDFView(
        autoSpacing: false,
        filePath: localPath,
      ) : Center(child: SpinKitCircle(
        color: AppColor.defaultColor,
      )),
    );
  }
}
