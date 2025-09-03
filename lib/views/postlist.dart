import 'package:flutter/material.dart';
import 'package:oquindolabact6/model/userdata.dart';
import 'package:oquindolabact6/model/userpost.dart';
import 'package:oquindolabact6/views/profileview.dart';

class Postlist extends StatefulWidget {
  const Postlist({super.key, required this.userdata});
  final Userdata userdata;

  @override
  State<Postlist> createState() => _PostlistState();
}

class _PostlistState extends State<Postlist> {
  var nameTxtStyle = const TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

  void gotoPage(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }

  Widget buttons(Userpost userPost) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: userPost.isLiked ? Colors.blue : Colors.grey,
        ),
        onPressed: () {
          setState(() {
            userPost.isLiked = !userPost.isLiked;
          });
        },
        icon: const Icon(Icons.thumb_up),
        label: const Text('Like'),
      ),
      TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: Colors.grey),
        onPressed: () {},
        icon: const Icon(Icons.message),
        label: const Text('Comment'),
      ),
      TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: Colors.grey),
        onPressed: () {},
        icon: const Icon(Icons.share),
        label: const Text('Share'),
      ),
    ],
  );

  Widget postCount(Userpost userPost) => Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text('${userPost.numComments} Comments'),
      const SizedBox(width: 20),
      Text('${userPost.numShare} Shares'),
    ],
  );

  Widget postImage(Userpost userPost) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Container(
      height: 350,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(userPost.postImg),
          fit: BoxFit.fill,
        ),
      ),
    ),
  );

  Widget postHeader(Userpost userPost) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage(userPost.userImg),
        ),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(userPost.userName, style: nameTxtStyle),
          Row(
            children: [
              Text('${userPost.time} • '),
              const Icon(Icons.people, size: 10),
            ],
          ),
        ],
      ),
    ],
  );

  Widget showPost(Userpost userPost) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      postHeader(userPost),
      Container(
        margin: const EdgeInsets.all(8),
        child: Text(userPost.postContent),
      ),
      postImage(userPost),
      postCount(userPost),
      const Divider(),
      buttons(userPost),
      Container(height: 10, color: Colors.grey[200]),
      const SizedBox(height: 15),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: widget.userdata.userList.map((userPost) {
        return InkWell(
          onTap: () {
            // ✅ Pass both userpost and userdata to Profileview
            gotoPage(
              context,
              Profileview(userpost: userPost, userdata: widget.userdata),
            );
          },
          child: showPost(userPost),
        );
      }).toList(),
    );
  }
}
