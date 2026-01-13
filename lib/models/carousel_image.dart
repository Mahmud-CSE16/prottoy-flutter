class CarouselImage{
  int serialNumber;
  String imageUrl;
  String clickUrl;

  CarouselImage({this.serialNumber, this.imageUrl,this.clickUrl});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["serialNumber"] = this.serialNumber;
    data["imageUrl"] = this.imageUrl;
    data["clickUrl"] = this.clickUrl;
    return data;
  }


  CarouselImage.fromJson(Map<String, dynamic> data) {
    serialNumber = data["serialNumber"];
    imageUrl = data["imageUrl"];
    clickUrl = data["clickUrl"];
  }
}