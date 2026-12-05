import 'package:Caasi_mobprog_4A/constants.dart';
import 'package:Caasi_mobprog_4A/widgets/custom_button.dart';
import 'package:Caasi_mobprog_4A/widgets/custom_info.dart';
import 'package:Caasi_mobprog_4A/widgets/custom_text.dart';
import 'package:Caasi_mobprog_4A/widgets/post_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://template.canva.com/EAECJXaRRew/3/0/1600w-4SpKW5MtQ14.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: const NetworkImage(
                            'https://picsum.photos/id/237/536/354',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Lance Caasi',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '10K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '2k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: "Follow", onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    TabBar(
                      indicatorColor: fbDarkPrimary,
                      tabs: [
                        Tab(
                          child: CustomText(
                            text: 'Posts',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                          ),
                        ),
                        Tab(
                          child: CustomText(
                            text: 'About',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                          ),
                        ),
                        Tab(
                          child: CustomText(
                            text: 'Photos',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: ScreenUtil().setHeight(800),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: const [
        PostCard(
          userName: 'Lance Caasi',
          postContent: 'Ang init ramdam ko na Elnino.',
          date: 'Today at 3:30 PM',
          numOfLikes: 45,
          avatarImage: 'https://picsum.photos/id/237/536/354',
          profileImage: null,
        ),
        PostCard(
          userName: 'Lance Caasi',
          postContent: 'Baka naman may pag pa kape dyan.',
          date: 'Yesterday at 1:50 AM',
          numOfLikes: 67,
          avatarImage: 'https://picsum.photos/id/237/536/354',
          profileImage: null,
        ),
        PostCard(
          userName: 'Lance Caasi',
          postContent: 'Ang lamig dito sa baguio',
          date: '1 day ago at 7:31 AM',
          numOfLikes: 950,
          avatarImage: 'https://picsum.photos/id/237/536/354',
          profileImage: null,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: const [
        CustomInfo(
          name: 'Works',
          post: 'Ceo of Mcdonalds',
          description: 'Nothing is impossible just believe in God',
          avatarImage: 'https://picsum.photos/id/237/536/354',
          profileImage: null,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Education',
          post: 'Bachelor of Science in Information Technology',
          description: 'Studied at National University-Manila',
          avatarImage: 'https://picsum.photos/id/237/536/354',
          profileImage: null,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Hiking / Playing sports/Camping',
          description: 'I just enjoy my life to the fullest',
          avatarImage: 'https://picsum.photos/id/237/536/354',
          profileImage: null,
          atProfiles: true,
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQThW9wg6giKz6PPzIpRIn_TLfozvy1apitFNf58AbLTA&s=10',
          fit: BoxFit.cover,
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_8qgLnijJ6Ie5-vv4CGpbWvt_xzLXSEogIhhPpODvkQ&s=10',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[200],
          child: Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWEJ-gwXB44r0BDGysyWx9STjRWYCuxAlsd7DuKAN-gg&s=10',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMeoIiTXK01hVMJHjDVon7V09CYb7XHTvV0MPGGPuIWw&s=10',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}
