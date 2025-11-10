import 'package:flutter/material.dart';
import 'package:social_media_clone_act6/views/profile.view.dart';
import '../model/userdata.dart';
import '../model/userpost.dart';

class Postlist extends StatefulWidget {
  const Postlist({super.key, required this.userdata});
  final Userdata userdata;

  @override
  State<Postlist> createState() => _PostlistState();
}

class _PostlistState extends State<Postlist> {
  var nametxtStyle = const TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

  gotoPage (BuildContext context, dynamic page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }

  Widget buttons (Userpost userPost) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: (userPost.isLike) ? Colors.blue : Colors.grey,
        ),
        onPressed: () {
          setState(() {
            userPost.isLike = (userPost.isLike) ?  false: true;
          });
        },
        icon: const Icon(Icons.thumb_up),
        label: const Text('Like'),
      ),
      TextButton.icon(
      style: TextButton.styleFrom(foregroundColor: Colors.grey),
      onPressed: () {},
      icon: const Icon(Icons.message),
      label: const Text('Comment')
      ),
      TextButton.icon(
      style: TextButton.styleFrom(foregroundColor: Colors.grey),
      onPressed: () {},
      icon: const Icon(Icons.share),
      label: const Text('Share')
      )
    ],
  );

  Widget postCount (Userpost userPost) => Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text('${userPost.numComments}Comments'),
      const Text(''),
      const SizedBox(width: 20),
      Text('${userPost.numComments}Shares')
    ],
  );

  Widget postImage (Userpost userPost) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Container(
      height: 350,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(userPost.postImg),
          fit: BoxFit.fill,
        )
      ),
    ),
  );
  Widget postHeader (Userpost userPost) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage(userPost.userImg),
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(userPost.username, style: nametxtStyle),
          Row(
            children: [
              Text('${userPost.time} . '),
              const Icon(Icons.people, size: 18),
            ],
          )
        ],
      )
    ],
  );
  Widget  showPost (Userpost userPost) => Column(
    children: [
      postHeader(userPost),
      Container(
        margin: const EdgeInsets.all(8),
        child: Row(children: [Text(userPost.postContent, style: nametxtStyle)]),
      ),
      postImage(userPost),
      postCount(userPost),
      const Divider(),
      buttons(userPost),
      SizedBox(height:10, child: Container(color: Colors.grey)),
      const SizedBox(height: 15),
    ],
  );
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: ListView(
        shrinkWrap: true,
        children: widget.userdata.userList.map((userPost) {
          return InkWell(
            onTap: () {
              gotoPage(context, ProfileView(userPost: userPost));
            },
            child: showPost(userPost),
          );
        }).toList(),
      ),
    );
  }
}