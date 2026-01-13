class PreviousYear{
  String id;
  String board;
  int year;

  PreviousYear({this.board, this.year,});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["board"] = this.board;
    data["year"] = this.year;
    return data;
  }


  PreviousYear.fromJson(Map<String, dynamic> data) {
    board = data["board"];
    year = data["year"].round();
  }
}