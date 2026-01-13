class Account{
  String name;
  String accountNumber;

  Account({this.name, this.accountNumber});


  static List<Account> getAccounts(){
    return [
      Account(name: "Bkash",accountNumber: "01300501395"),
      Account(name: "Nagad",accountNumber: "01300501395"),
      Account(name: "Rocket",accountNumber: "013005013958"),
      //Account(name: "SSLCommerz",accountNumber: "013005013958"),
    ];
  }
}