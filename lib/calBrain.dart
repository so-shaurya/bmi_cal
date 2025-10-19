import 'dart:math';

class CalBrain {
  CalBrain({this.height, this.weight});
  final int? height;
  final int? weight;
  late double _bmi;
  String calcBrain() {
    _bmi = weight! / pow(height! / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi >= 25)
      return "OverWeight";
    else if (_bmi > 18.5)
      return "Normal";
    else
      return "UnderWeight";
  }

  String getMess() {
    if (_bmi >= 25)
      return "You have a higher then normal body weight. Try Exercising more";
    else if (_bmi > 18.5)
      return "You have normal body weight. Good job";
    else
      return "You are UnderWeight. Eat a bit more";
  }
}
