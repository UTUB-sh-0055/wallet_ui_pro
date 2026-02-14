

class PocketData {

   final String  personName;
   final String  totalAmount;
   final String  changeAmount;
   final bool isPositive;

   PocketData({
     required this.personName,
     required this.totalAmount,
     required this.changeAmount,
     required this.isPositive,
});
}

List<PocketData> pocketData = [

  PocketData(
    personName: 'Lucas Brown',
    totalAmount: '\$6500',
    changeAmount: '\$35.20',
    isPositive: true,
  ),
  PocketData(
    personName: 'Emma Johnson',
    totalAmount: '\$7200',
    changeAmount: '\$12.75',
    isPositive: false,
  ),
  PocketData(
    personName: 'Harper Russo',
    totalAmount: '\$8000',
    changeAmount: '\$20.00',
    isPositive: false,
  ),
  PocketData(
    personName: 'Juliana Silva',
    totalAmount: '\$7000',
    changeAmount: '\$53.45',
    isPositive: true,
  ),
  PocketData(
    personName: 'Daniel Gallego',
    totalAmount: '\$9000',
    changeAmount: '\$1.5',
    isPositive:  false,
  ),

];