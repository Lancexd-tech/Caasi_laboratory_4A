import 'package:Caasi_mobprog_4A/widgets/post_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0FDFA),
      child: ListView(
        children: const [
          PostCard(
            userName: 'Pacita Dela Cruz',
            postContent:
                'sino nag tapon ng basura sa harap ng bahay ko? grabe, ang dumi.',
            date: '15 mins ago',
            numOfLikes: 45,
            hasImage: true,
            hasprofileImage: true,
            postImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfQlh1-3akjf6ROYajdbzhYsoWAZG4iXlx-Ou_2IfLrw&s=10',
            profileImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLpESv1FywILjFwk_yDN_OocBcgEjEPiOGPt7PRCFCAQ&s=10',
            avatarImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLpESv1FywILjFwk_yDN_OocBcgEjEPiOGPt7PRCFCAQ&s=10',
          ),
          PostCard(
            userName: 'Lean Guarino',
            postContent: 'kakainis, nasira yung cellphone ko',
            date: '40 mins ago',
            numOfLikes: 21,
            hasImage: true,
            hasprofileImage: true,
            postImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfg5Bm2px5ejbo9PS_duWRSxDy2e894uf_7zZpL7DZS7aJMEjaETyiST4&s=10',
            profileImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShldv47lp_CzUfLPSNSo1qbKxQMn1nuH_JOinJ6vFlQQ&s=10',
            avatarImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShldv47lp_CzUfLPSNSo1qbKxQMn1nuH_JOinJ6vFlQQ&s=10',
          ),
          PostCard(
            userName: 'Carlo Batumbakal',
            postContent: 'My view ganda mga pree',
            date: '1 hour ago',
            numOfLikes: 99,
            hasImage: true,
            hasprofileImage: true,
            postImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRpIulLo0WmfKkbokT9U2_BooO3aPdJh89BZHlbkWvcg&s=10',
            profileImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR2f0cwASMHXFMLXBrh3ENkXBmTKNtGoODd4eM9CpdpnQ&s=10',
            avatarImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR2f0cwASMHXFMLXBrh3ENkXBmTKNtGoODd4eM9CpdpnQ&s=10',
          ),
          PostCard(
            userName: 'Renz Capinig',
            postContent: 'Sira nanaman motor ko pano ko papasok nito',
            date: '2 hours ago',
            numOfLikes: 11,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/post 4.jpg',
            profileImage: 'assets/images/prof 4.jpg',
            avatarImage: 'assets/images/prof 4.jpg',
          ),
          PostCard(
            userName: 'Althea Villanueva',
            postContent: 'good morning mga sissy',
            date: '3 hours ago',
            numOfLikes: 70,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/post 5.jpg',
            profileImage: 'assets/images/prof 5.jpg',
            avatarImage: 'assets/images/prof 5.jpg',
          ),
          PostCard(
            userName: 'Julius Nepomuceno',
            postContent: 'baha nanaman samin hayss.',
            date: '4 hours ago',
            numOfLikes: 2,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/post 6.jpg',
            profileImage: 'assets/images/prof 6.jpg',
            avatarImage: 'assets/images/prof 6.jpg',
          ),
          PostCard(
            userName: 'Renz Pascual',
            postContent: 'Manok na pula ng tatay ko',
            date: '5 hours ago',
            numOfLikes: 1,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/post 7.jpg',
            profileImage: 'assets/images/prof 7.jpg',
            avatarImage: 'assets/images/prof 7.jpg',
          ),
          PostCard(
            userName: 'Lala Sotto',
            postContent: 'ang lamig ng panahon',
            date: 'Yesterday at 6:45 AM',
            numOfLikes: 30,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/post 8.jpg',
            profileImage: 'assets/images/prof 8.jpg',
            avatarImage: 'assets/images/prof 8.jpg',
          ),
          PostCard(
            userName: 'Vicky Stan',
            postContent: 'mga halaman ko',
            date: 'Yesterday at 7:20 AM',
            numOfLikes: 12,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/post 9.jpg',
            profileImage: 'assets/images/prof 9.jpg',
            avatarImage: 'assets/images/prof 9.jpg',
          ),
        ],
      ),
    );
  }
}
