class Badge{
  String name;
  double points;

  Badge({this.name,this.points});


  static getBadge(String name){
    switch(name){
      case "Prodigy":{
        return Badge(name: "Prodigy",points: 0);
      }
      case "Scholar":{
        return Badge(name: "Scholar",points: 1000);
      }
      case "Genius":{
        return Badge(name: "Genius",points: 2000);
      }
      case "Expert":{
        return Badge(name: "Expert",points: 5000);
      }
      case "Wizard":{
        return Badge(name: "Wizard",points: 10000);
      }
    }
  }

}