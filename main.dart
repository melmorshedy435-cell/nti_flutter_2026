void main() {
  const double monthlyFee = 450;

  final int membershipId = 1024;
  final String name = 'Youssef';

  int age = 24;
  double weight = 80.0;
  double height = 1.78;

  weight = 78.5;

  bool isActive = true;

  late String coachName;
  coachName = 'Captain Hamada';

  double bmi = weight / (height * height);

  print('========== GYM CARD ==========');
  print('ID: $membershipId | Name: $name');
  print('Age: $age | Weight: $weight kg | Height: $height m');
  print('BMI: ${bmi.toStringAsFixed(1)}');
  print('Coach: $coachName');
  print('Active: $isActive | Monthly fee: $monthlyFee EGP');
  print('==============================');
}
