import "friend.dart";
import "usercomment.dart";
import "userpost.dart";
import "account.dart";

class Userdata {
  List<Userpost> userList = [
    Userpost(
      userImg: 'assets/personal1.jpg',
      username: 'John Doe',
      time: '2 hrs ago',
      postContent: 'Had a great day at the beach!',
      postImg: 'assets/personal5.jpg',
      numComments: '24',
      numShare: '5',
      isLike: false,
    ),

    Userpost(
      userImg: 'assets/personal2.jpg',
      username: 'Jane Smith',
      time: '3 hrs ago',
      postContent: 'Loving the new cafe in town.',
      postImg: 'assets/cafe.png',
      numComments: '18',
      numShare: '3',
      isLike: true,
    ),

    Userpost(
      userImg: 'assets/personal3.jpg',
      username: 'Mike Johnson',
      time: '5 hrs ago',
      postContent: 'Just finished a 10k run!',
      postImg: 'assets/runGirl.jpg',
      numComments: '30',
      numShare: '7',
      isLike: false,
    ),

    Userpost( 
      userImg: 'assets/personal4.jpg',
      username: 'Johnson Stewart',
      time: '5 hrs ago',
      postContent: 'Just finished a 10k run!',
      postImg: 'assets/runBoy.jpg',
      numComments: '12',
      numShare: '2',
      isLike: true,
    ),
    
  ];

  List<Friend> friendList = [
    Friend(img: 'assets/personal1.jpg', name: 'Alice'),
    Friend(img: 'assets/personal2.jpg', name: 'Bob'), 
    Friend(img: 'assets/personal3.jpg', name: 'Charlie'), 
    Friend(img: 'assets/personal4.jpg', name: 'Diana'),
    Friend(img: 'assets/personal5.jpg', name: 'Ethan'),
    Friend(img: 'assets/personal6.jpg', name: 'Fiona'),
  ];

  List<Usercomment> commentList = [
    Usercomment(
      commenterImg: 'assets/personal2.jpg', 
      commenterName: 'Jane Smith',
      commentTime: '1 hr ago',
      commentContent: 'Looks fun!',
    ),

    Usercomment(
      commenterImg: 'assets/personal3.jpg', 
      commenterName: 'Mike Johnson', 
      commentTime: '30 mins ago', 
      commentContent: 'Wish I was there!',
      ),

    Usercomment(
      commenterImg: 'assets/personal4.jpg', 
      commenterName: 'Emily Davis', 
      commentTime: '15 mins ago', 
      commentContent: 'Great photo!',
      ),
  ];


  Account myUserAccount = Account(
    name: 'Michael Aguido L. Velez',
    email: 'michaelvelez@gmail.com',
    img: 'assets/personal2,jpg',
    numFollowers: '1 Million',
    numPosts: '350',
    numFollowing: '500' ,
    numFriends: '400',
  );

  }

