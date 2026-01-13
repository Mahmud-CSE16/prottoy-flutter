class SubjectCourse{
  String id;
  String subjectId;
  String level;
  String name;
  String book;
  List<dynamic> chapters;

  SubjectCourse({this.id,this.level,this.subjectId, this.name, this.book});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["subjectId"] = this.subjectId;
    data["level"] = this.level;
    data["name"] = this.name;
    data["chapters"] = this.chapters;
    data["book"] = this.book;

    return data;
  }


  SubjectCourse.fromJson(Map<String, dynamic> data) {

    this.name = data["name"];
    this.subjectId = data["subjectId"];
    this.level = data["level"];
    this.book = data["book"];
    this.chapters = data["chapters"];

  }

  bool operator ==(dynamic other) =>
      other != null && other is SubjectCourse && this.id == other.id;

  @override
  int get hashCode => super.hashCode;


  @override
  String toString(){
    return name;
  }


  static SubjectCourse getSubject(String name){
    switch(name){

      case "CollegeAdmission-BIO":{
        return SubjectCourse(id:"CollegeAdmission-BIO",subjectId: "CollegeAdmission-BIO",name: "Biology");
      }

      case "PH01":
      case "Physics-I":{
        return SubjectCourse(id:"PH01",subjectId: "PH01",name: "Physics-I");
      }
      case "PH02":
      case "Physics-II":{
        return SubjectCourse(id:"PH02",subjectId: "PH02",name: "Physics-II");
      }
      case "CH01":
      case "Chemistry-I":{
        return SubjectCourse(id:"CH01",subjectId: "CH01",name: "Chemistry-I");
      }
      case "CH02":
      case "Chemistry-II":{
        return SubjectCourse(id:"CH02",subjectId: "CH02",name: "Chemistry-II");
      }
      case "MT01":
      case "Math-I":{
        return SubjectCourse(id:"MT01",subjectId: "MT01",name: "Math-I");
      }
      case "MT02":
      case "Math-II":{
        return SubjectCourse(id:"MT02",subjectId: "MT02",name: "Math-II");
      }
      case "BIO01":
      case "Biology-I":{
        return SubjectCourse(id:"BIO01",subjectId: "BIO01",name: "Biology-I");
      }
      case "BIO02":
      case "Biology-II":{
        return SubjectCourse(id:"BIO02",subjectId: "BIO02",name: "Biology-II");
      }
      case "ENG":
      case "English":{
        return SubjectCourse(id:"ENG",subjectId: "ENG",name: "English");
      }
      case "ICT":
      case "ICT":{
        return SubjectCourse(id:"ICT",subjectId: "ICT",name: "ICT");
      }
      case "GK":
      case "GK":{
        return SubjectCourse(id:"GK",subjectId: "GK",name: "GK");
      }
      case "PH01IS":{
        return SubjectCourse(id: "PH01IS",subjectId: "PH01",name: "Physics-I", book: "ইসহাক স্যার");
      }
      case "CH01HN":{
        return SubjectCourse(id: "CH01HN",subjectId: "CH01", name: "Chemistry-I",book: "হাজারী ও নাগ");
      }
      case "MT01KU":{
        return  SubjectCourse(id: "MT01KU",subjectId: "MT01",name: "Math-I",book: "কেতাব উদ্দীন");
      }
      default:{
        return SubjectCourse(id:"App",subjectId: "App",name: "App");
      }
    }
  }


  static List<SubjectCourse> getSubjects(String level){
    switch(level){

      //SSC
      case "SSC":
      case "SSC All":{
        return <SubjectCourse>[
          SubjectCourse(id: "SSC-PH",subjectId: "SSC-PH",level: "SSC",name: "Physics"),
          SubjectCourse(id: "SSC-CH",subjectId: "SSC-CH",level: "SSC",name: "Chemistry"),
          SubjectCourse(id: "SSC-G-MT",subjectId: "SSC-G-MT",level: "SSC",name: "General Math"),
          SubjectCourse(id: "SSC-H-MT",subjectId: "SSC-H-MT",level: "SSC",name: "Higher Math"),
          SubjectCourse(id: "SSC-BIO",subjectId: "SSC-BIO",level: "SSC",name: "Biology"),
          SubjectCourse(id: "SSC-ENG",subjectId: "SSC-ENG",level: "SSC",name: "English"),
        ];
      }
      case "CollegeAdmission":
      case "CollegeAdmission All":{
        return <SubjectCourse>[
          SubjectCourse(id: "SSC-PH",subjectId: "SSC-PH",level: "CollegeAdmission",name: "Physics"),
          SubjectCourse(id: "SSC-CH",subjectId: "SSC-CH",level: "CollegeAdmission",name: "Chemistry"),
          SubjectCourse(id: "SSC-G-MT",subjectId: "SSC-G-MT",level: "CollegeAdmission",name: "General Math"),
          SubjectCourse(id: "SSC-H-MT",subjectId: "SSC-H-MT",level: "CollegeAdmission",name: "Higher Math"),
          SubjectCourse(id: "SSC-BIO",subjectId: "SSC-BIO",level: "CollegeAdmission",name: "Biology"),
          SubjectCourse(id: "SSC-ENG",subjectId: "SSC-ENG",level: "CollegeAdmission",name: "English"),
        ];
      }
      case "SSC Courses":
      case "CollegeAdmission Courses":{
        return <SubjectCourse>[
          SubjectCourse(id: "SSC-PH",subjectId: "SSC-PH",level: "SSC",name: "Physics"),
          SubjectCourse(id: "SSC-CH",subjectId: "SSC-CH",level: "SSC",name: "Chemistry"),
          SubjectCourse(id: "SSC-G-MT",subjectId: "SSC-G-MT",level: "SSC",name: "General Math"),
          SubjectCourse(id: "SSC-H-MT",subjectId: "SSC-H-MT",level: "SSC",name: "Higher Math"),
          SubjectCourse(id: "SSC-BIO",subjectId: "SSC-BIO",level: "SSC",name: "Biology"),
        ];
      }


      //HSC
      case "HSC All":{
        return <SubjectCourse>[
          SubjectCourse(id: "PH01", subjectId: "PH01",level: "HSC",name: "Physics-I"),
          SubjectCourse(id: "PH02", subjectId: "PH02",level: "HSC",name: "Physics-II"),
          SubjectCourse(id: "CH01", subjectId: "CH01",level: "HSC",name: "Chemistry-I"),
          SubjectCourse(id: "CH02", subjectId: "CH02",level: "HSC",name: "Chemistry-II"),
          SubjectCourse(id: "MT01", subjectId: "MT01",level: "HSC",name: "Math-I"),
          SubjectCourse(id: "MT02", subjectId: "MT02",level: "HSC",name: "Math-II"),
          SubjectCourse(id: "BIO01", subjectId: "BIO01",level: "HSC",name: "Biology-I"),
          SubjectCourse(id: "BIO02", subjectId: "BIO02",level: "HSC",name: "Biology-II"),
          SubjectCourse(id: "ENG", subjectId: "ENG",level: "HSC",name: "English"),
          SubjectCourse(id: "ICT", subjectId: "ICT",level: "HSC",name: "ICT"),
          SubjectCourse(id: "GK", subjectId: "GK",level: "HSC",name: "GK"),
        ];
      }
      case "Medical Courses":
      case "Engineering Courses":
      case "Varsity Courses":
      case "Admission Courses":
      case "HSC Courses":{
        return <SubjectCourse>[
          SubjectCourse(id: "PH01",subjectId: "PH01",level: "HSC",name: "Physics-I"),
          //Subject(id: "PH02",name: "Physics-II"),
          SubjectCourse(id: "CH01",subjectId: "CH01",level: "HSC",name: "Chemistry-I"),
          //Subject(id: "CH02",name: "Chemistry-II"),
          SubjectCourse(id: "MT01",subjectId: "MT01",level: "HSC",name: "Math-I"),
          //Subject(id: "MT02",name: "Math-II"),
          SubjectCourse(id: "BIO01",subjectId: "BIO01",level: "HSC",name: "Biology-I"),
          SubjectCourse(id: "BIO02",subjectId: "BIO02",level: "HSC",name: "Biology-II"),
          //Subject(id: "ENG",name: "English"),
          //Subject(id: "ICT",name: "ICT"),
          //Subject(id: "GK",name: "GK"),
        ];
      }

      case "HSC Math Solve":{
        return <SubjectCourse>[
          SubjectCourse(id: "PH01IS",subjectId: "PH01",level: "HSC",name: "Physics-I", book: "ইসহাক স্যার"),
          //Subject(id: "PH02",name: "Physics-II"),
          SubjectCourse(id: "CH01HN",subjectId: "CH01",level: "HSC", name: "Chemistry-I",book: "হাজারী ও নাগ"),
          //Subject(id: "CH02",name: "Chemistry-II"),
          SubjectCourse(id: "MT01KU",subjectId: "MT01",level: "HSC",name: "Math-I",book: "কেতাব উদ্দীন"),
          //Subject(id: "MT02",name: "Math-II"),
          // Subject(id: "BIO01",name: "Biology-I"),
          // Subject(id: "BIO02",name: "Biology-II"),
          //Subject(id: "ENG",name: "English"),
          //Subject(id: "ICT",name: "ICT"),
          //Subject(id: "GK",name: "GK"),
        ];
      }

      case "Varsity":{
        return <SubjectCourse>[
          SubjectCourse(id: "PH01", subjectId: "PH01",name: "Physics-I"),
          SubjectCourse(id: "PH02", subjectId: "PH02",name: "Physics-II"),
          SubjectCourse(id: "CH01", subjectId: "CH01",name: "Chemistry-I"),
          SubjectCourse(id: "CH02", subjectId: "CH02",name: "Chemistry-II"),
          SubjectCourse(id: "MT01", subjectId: "MT01",name: "Math-I"),
          SubjectCourse(id: "MT02", subjectId: "MT02",name: "Math-II"),
          SubjectCourse(id: "BIO01", subjectId: "BIO01",name: "Biology-I"),
          SubjectCourse(id: "BIO02", subjectId: "BIO02",name: "Biology-II"),
          SubjectCourse(id: "ENG", subjectId: "ENG",name: "English"),
          SubjectCourse(id: "GK", subjectId: "GK",name: "GK"),
        ];
      }
      case "Engineering":{
        return <SubjectCourse>[
          SubjectCourse(id: "PH01", subjectId: "PH01",name: "Physics-I"),
          SubjectCourse(id: "PH02", subjectId: "PH02",name: "Physics-II"),
          SubjectCourse(id: "CH01", subjectId: "CH01",name: "Chemistry-I"),
          SubjectCourse(id: "CH02", subjectId: "CH02",name: "Chemistry-II"),
          SubjectCourse(id: "MT01", subjectId: "MT01",name: "Math-I"),
          SubjectCourse(id: "MT02", subjectId: "MT02",name: "Math-II"),
          SubjectCourse(id: "ENG", subjectId: "ENG",name: "English"),
        ];
      }
      case "Medical":{
        return <SubjectCourse>[
          SubjectCourse(id: "PH01", subjectId: "PH01",name: "Physics-I"),
          SubjectCourse(id: "PH02", subjectId: "PH02",name: "Physics-II"),
          SubjectCourse(id: "CH01", subjectId: "CH01",name: "Chemistry-I"),
          SubjectCourse(id: "CH02", subjectId: "CH02",name: "Chemistry-II"),
          SubjectCourse(id: "BIO01", subjectId: "BIO01",name: "Biology-I"),
          SubjectCourse(id: "BIO02", subjectId: "BIO02",name: "Biology-II"),
          SubjectCourse(id: "ENG", subjectId: "ENG",name: "English"),
          SubjectCourse(id: "GK", subjectId: "GK",name: "GK"),
        ];
      }
      case "HSC":{
        return <SubjectCourse>[
          SubjectCourse(id: "PH01", subjectId: "PH01",level: "HSC",name: "Physics-I"),
          SubjectCourse(id: "PH02", subjectId: "PH02",level: "HSC",name: "Physics-II"),
          SubjectCourse(id: "CH01", subjectId: "CH01",level: "HSC",name: "Chemistry-I"),
          SubjectCourse(id: "CH02", subjectId: "CH02",level: "HSC",name: "Chemistry-II"),
          SubjectCourse(id: "MT01", subjectId: "MT01",level: "HSC",name: "Math-I"),
          SubjectCourse(id: "MT02", subjectId: "MT02",level: "HSC",name: "Math-II"),
          SubjectCourse(id: "BIO01", subjectId: "BIO01",level: "HSC",name: "Biology-I"),
          SubjectCourse(id: "BIO02", subjectId: "BIO02",level: "HSC",name: "Biology-II"),
          SubjectCourse(id: "ENG", subjectId: "ENG",level: "HSC",name: "English"),
          SubjectCourse(id: "ICT", subjectId: "ICT",level: "HSC",name: "ICT"),
        ];
      }
      default:{
        return <SubjectCourse>[
          // Subject(subjectId: "PH01",name: "Physics-I"),
          // Subject(subjectId: "PH02",name: "Physics-II"),
          // Subject(subjectId: "CH01",name: "Chemistry-I"),
          // Subject(subjectId: "CH02",name: "Chemistry-II"),
          // Subject(subjectId: "MT01",name: "Math-I"),
          // Subject(subjectId: "MT02",name: "Math-II"),
          // Subject(subjectId: "BIO01",name: "Biology-I"),
          // Subject(subjectId: "BIO02",name: "Biology-II"),
          // Subject(subjectId: "ENG",name: "English"),
          // Subject(subjectId: "ICT",name: "ICT"),
          // Subject(subjectId: "GK",name: "GK"),
        ];
      }
    }
  }
}