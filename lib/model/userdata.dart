import 'friends.dart';
import 'usercomment.dart';
import 'userpost.dart';
import 'account.dart';

class Userdata {
  List<Userpost> userList = [
    Userpost(
      userImg: 'assets/profiles/dave_jones.jpg',
      userName: 'Dave Jones',
      time: '2 hours ago',
      postContent: 'YG Mah Whaaaat',
      postImg: 'assets/posts/yg.webp',
      numComments: '4',
      numShare: '5',
      isLiked: false,
    ),
    Userpost(
      userImg: 'assets/profiles/zeta.png',
      userName: 'Zeta',
      time: '3 hours ago',
      postContent: 'Rawr',
      postImg: 'assets/posts/meow-meow.jpg',
      numComments: '4',
      numShare: '5',
      isLiked: false,
    ),
  ];

  List<Friend> friendList = [
    Friend(img: 'assets/profiles/person1.png', name: 'Johnson'),
    Friend(img: 'assets/profiles/person2.jpg', name: 'Maia'),
    Friend(img: 'assets/profiles/person3.jpg', name: 'Grey'),
    Friend(img: 'assets/profiles/person4.webp', name: 'Jackson'),
  ];

  List<Usercomment> commentList = [
    Usercomment(
      commenterimg: 'assets/profiles/person1.png',
      commenterName: 'Johnson',
      commentTime: '1 min ago',
      commentContent: 'Damn',
    ),
    Usercomment(
      commenterimg: 'assets/profiles/person2.jpg',
      commenterName: 'Maia',
      commentTime: '4 mins ago',
      commentContent: 'Whyyyyy',
    ),
    Usercomment(
      commenterimg: 'assets/profiles/person3.jpg',
      commenterName: 'Grey',
      commentTime: '39 mins ago',
      commentContent: 'This bro is tripping',
    ),
    Usercomment(
      commenterimg: 'assets/profiles/person4.webp',
      commenterName: 'Jackson',
      commentTime: '1 hour ago',
      commentContent: 'Nice one Bro',
    ),
  ];

  Account myUserAccount = Account(
    name: 'John David',
    email: 'daveshepard949@gmail.com',
    img: 'assets/profiles/jd.jpg',
    numFollowers: '5',
    numPosts: '1',
    numFollowing: '69',
    numFriends: '100',
  );
}
