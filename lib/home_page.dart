import 'package:bmi_cal/resultPage.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'calBrain.dart';

enum Gender { male, female }

Color inactiveCardColor = Colors.grey[850]!;
Color activeCardColor = Colors.grey[900]!;
Color maleCardColor = inactiveCardColor;
Color femaleCardColor = inactiveCardColor;

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => _homePageState();
}

int height = 180;
int weight = 60;
int age = 20;
void pressedOn(Gender gender) {
  if (gender == Gender.male) {
    maleCardColor = activeCardColor;
    femaleCardColor = inactiveCardColor;
  }
  if (gender == Gender.female) {
    femaleCardColor = activeCardColor;
    maleCardColor = inactiveCardColor;
  }
}

class _homePageState extends State<homePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("BMI CALCULATOR"))),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        pressedOn(Gender.male);
                      });
                    },
                    child: cardContainer(
                      colorOfCard: maleCardColor,
                      cardChild: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            FontAwesomeIcons.mars,
                            size: 80,
                            color: Colors.grey[500],
                          ),
                          SizedBox(height: 15),
                          Text(
                            "MALE",
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        pressedOn(Gender.female);
                      });
                    },
                    child: cardContainer(
                      colorOfCard: femaleCardColor,
                      cardChild: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            FontAwesomeIcons.venus,
                            size: 80,
                            color: Colors.grey[500],
                          ),
                          SizedBox(height: 15),
                          Text(
                            "FEMALE",
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: cardContainer(
                    colorOfCard: Colors.grey[900],
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "HEIGHT",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              height.toString(),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 45,
                              ),
                            ),
                            Text("CM"),
                          ],
                        ),
                        SizedBox(height: 8),
                        Slider(
                          value: height.toDouble(),
                          activeColor: Colors.grey[400],
                          inactiveColor: Colors.grey[850],

                          min: 120,
                          max: 230,
                          onChanged: (double newHeight) {
                            setState(() {
                              height = newHeight.toInt();
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: cardContainer(
                    colorOfCard: Colors.grey[900],
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "WEIGHT",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                          ),
                        ),
                        Text(
                          weight.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 45,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  weight--;
                                });
                              },
                              child: CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.grey[400],
                                child: Icon(
                                  Icons.remove,
                                  size: 35,
                                  color: Colors.black,
                                ),
                              ),
                            ),

                            SizedBox(width: 15),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  weight++;
                                });
                              },
                              child: CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.grey[400],
                                child: Icon(
                                  Icons.add,
                                  size: 35,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: cardContainer(
                    colorOfCard: Colors.grey[900],
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "AGE",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                          ),
                        ),
                        Text(
                          age.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 45,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  age--;
                                });
                              },
                              child: CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.grey[400],
                                child: Icon(
                                  Icons.remove,
                                  size: 35,
                                  color: Colors.black,
                                ),
                              ),
                            ),

                            SizedBox(width: 15),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  age++;
                                });
                              },
                              child: CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.grey[400],
                                child: Icon(
                                  Icons.add,
                                  size: 35,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              CalBrain calc = CalBrain(height: height, weight: weight);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => page(
                    bmiResult: calc.calcBrain(),
                    resultInfo: calc.getMess(),
                    resultText: calc.getResult(),
                  ),
                ),
              );
            },
            child: Container(
              height: 70,
              color: Colors.grey[500],
              width: double.infinity,
              child: Center(
                child: Text(
                  "CALCULATE",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                    color: Colors.grey[800],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class cardContainer extends StatelessWidget {
  const cardContainer({super.key, this.cardChild, @required this.colorOfCard});
  final Widget? cardChild;
  final Color? colorOfCard;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colorOfCard,
        borderRadius: BorderRadius.circular(10),
      ),
      child: cardChild,
    );
  }
}
