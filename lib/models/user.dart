
class AppUser{
  String uid;
  String name;
  String nameUppercase;
  String photoUrl;
  String email;
  String phone;
  String userType;
  String gender;
  String address;
  String district;
  DateTime birthDate;
  String quote;
  Map<String, String> institutes;
  String level;
  DateTime createdAt;



  AppUser({
      this.uid,
      this.name,
      this.nameUppercase,
      this.photoUrl,
      this.email,
      this.phone,
      this.userType,
      this.gender,
      this.address,
      this.district,
      this.birthDate,
      this.quote,
      this.institutes,
      this.level,
      this.createdAt});

  @override
  String toString() {
    return name;
  }



  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["uid"] = this.uid;
    data["name"] = this.name;
    data["nameUppercase"] = this.nameUppercase;
    data["photoUrl"] = this.photoUrl;
    data["email"] = this.email;
    data["phone"] = this.phone;
    data["userType"]=this.userType;
    data["gender"] = this.gender;
    data["address"] = this.address;
    data["district"] = this.district;
    data["birthDate"] = this.birthDate;
    data["quote"] = this.quote;
    data["institutes"] = this.institutes;
    data["level"] = this.level;
    data["createdAt"] = this.createdAt;
    return data;
  }


  AppUser.fromJson(Map<String, dynamic> data){
    uid = data["uid"];
    name = data["name"];
    nameUppercase = data["nameUppercase"];
    photoUrl = data["photoUrl"];
    email = data["email"];
    phone = data["phone"];
    userType = data["userType"];
    gender = data["gender"];
    address = data["address"];
    district = data["district"];
    birthDate = data["birthDate"]!=null?data["birthDate"].toDate():null;
    quote = data["quote"];

    institutes = data["institutes"]!=null?{
      "School": data["institutes"]["School"],
      "College": data["institutes"]["College"],
      "Varsity": data["institutes"]["Varsity"],
    }:null;

    level = data["level"];
    createdAt =data["createdAt"]!=null? data["createdAt"].toDate():null;
  }


}