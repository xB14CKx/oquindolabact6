import 'package:flutter/material.dart';
import 'package:oquindolabact6/model/userdata.dart';

class Infoheader extends StatelessWidget {
  const Infoheader({super.key, required this.userdata});

  final Userdata userdata;

  static const followTxtStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [Text('Followers'), Text('Following'), Text('Posts')],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              userdata.myUserAccount.numFollowers.toString(),
              style: followTxtStyle,
            ),
            Text(
              userdata.myUserAccount.numFollowing.toString(),
              style: followTxtStyle,
            ),
            Text(
              userdata.myUserAccount.numPosts.toString(),
              style: followTxtStyle,
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Divider(color: Colors.grey),
      ],
    );
  }
}
