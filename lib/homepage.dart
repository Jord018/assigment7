import 'package:flutter/widgets.dart';

class Homepage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
      return Center(
            child: Column(
              children: [
                Text('Hello World'),
              ],
            ),
          );
  }
}