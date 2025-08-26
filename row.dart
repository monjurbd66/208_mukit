import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: MyLayout()));

class MyLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,  // Black background color
        centerTitle: true,              // Center the title horizontally
        title: Text(
          'Column and Row Layout',
          style: TextStyle(color: Colors.white),  // White text color
        ),
      ),
      body: Stack(
        children: [
          // Main vertical layout (top row + middle container)
          Column(
            children: [
              SizedBox(height: 20),

              // Top Row with 3 square boxes labeled 1, 2, 3
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(3, (index) {
                  Color boxColor;
                  switch (index) {
                    case 0:
                      boxColor = Colors.red;
                      break;
                    case 1:
                      boxColor = Colors.green;
                      break;
                    case 2:
                    default:
                      boxColor = Colors.blue;
                  }
                  return Container(
                    width: 60,
                    height: 60,
                    color: boxColor,
                    alignment: Alignment.center,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  );
                }),
              ),

              Spacer(), // Push the large container to vertical middle

              // Large container in the middle
              Center(
                child: Container(
                  width: 300,
                  height: 150,
                  color: Colors.orange,
                  alignment: Alignment.center,
                  child: Text(
                    'Large Container',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),

              Spacer(flex: 3), // Push bottom boxes to the bottom space
            ],
          ),

          // Bottom left small box (violet)
          Positioned(
            bottom: 20,
            left: 20,
            child: Container(
              width: 80,
              height: 80,
              color: Colors.purple,
              alignment: Alignment.center,
              child: Text(
                'Left Box',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          // Bottom right small box (indigo)
          Positioned(
            bottom: 20,
            right: 20,
            child: Container(
              width: 80,
              height: 80,
              color: Colors.indigo,
              alignment: Alignment.center,
              child: Text(
                'Right Box',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}