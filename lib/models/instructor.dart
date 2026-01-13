class Instructor{
  String id;
  String name;
  String phone;
  String img;
  String designation;
  String bio;
  String experience;
  String shortInfo;
  SocialLinks socialLinks;


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["phone"] = this.phone;
    data["img"] = this.img;
    data["designation"] = this.designation;
    data["bio"] = this.bio;
    data["experience"] = this.experience;
    data["shortInfo"] = this.shortInfo;
    data["socialLinks"] = this.socialLinks.toJson();
    return data;
  }


  Instructor.fromJson(Map<String, dynamic> data) {
    name = data["name"];
    phone = data["phone"];
    img = data["img"];
    designation = data["designation"];
    bio = data["bio"];
    experience = data["experience"];
    shortInfo = data["shortInfo"];
    this.socialLinks = data["socialLinks"] != null? SocialLinks.fromJson(data["socialLinks"]):null;
  }
}

class SocialLinks{
  String fb;
  String instagram;
  String linkedIn;
  String portfolio;

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["fb"] = this.fb;
    data["instagram"] = this.instagram;
    data["linkedin"] = this.linkedIn;
    data["portfolio"] = this.portfolio;
    return data;
  }


  SocialLinks.fromJson(Map<String, dynamic> data) {

    fb = data["fb"];
    instagram = data["instagram"];
    linkedIn = data["linkedin"];
    portfolio = data["portfolio"];
  }
}