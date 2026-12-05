import 'package:Caasi_mobprog_4A/constants.dart';
import 'package:Caasi_mobprog_4A/screens/detail_screen.dart';
import 'package:Caasi_mobprog_4A/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final dynamic profileImage;
  final int? numOfLikes;
  final bool? hasImage;
  final bool? hasprofileImage;
  final String? postImage;
  final String avatarImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.profileImage,
    this.postImage,
    this.numOfLikes,
    this.hasImage,
    this.hasprofileImage,
    required this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    final String resolvedAvatar = avatarImage.isNotEmpty
        ? avatarImage
        : (profileImage?.toString() ?? '');
    final String resolvedPostImage = postImage ?? '';
    final int likesCount = numOfLikes ?? 0;

    return Card(
      color: fbTextColorWhite,
      margin: EdgeInsets.all(screenUtilSp),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: likesCount,
                imageUrl: (hasImage == true) ? resolvedPostImage : '',
                profileImageUrl: resolvedAvatar,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: fbLightPrimary,
                    radius: ScreenUtil().setSp(16),
                    backgroundImage: resolvedAvatar.isNotEmpty
                        ? (resolvedAvatar.startsWith('http')
                                  ? NetworkImage(resolvedAvatar)
                                  : AssetImage(resolvedAvatar))
                              as ImageProvider
                        : null,
                    child: resolvedAvatar.isEmpty
                        ? Icon(
                            Icons.person,
                            color: fbDarkPrimary,
                            size: ScreenUtil().setSp(16),
                          )
                        : null,
                  ),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: fbDarkPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: fbSecondary,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: fbPrimary,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz, color: fbSecondary),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: fbDarkPrimary,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              (hasImage == true && resolvedPostImage.isNotEmpty)
                  ? Padding(
                      padding: EdgeInsets.only(top: ScreenUtil().setHeight(5)),
                      child: Image(
                        image: resolvedPostImage.startsWith('http')
                            ? NetworkImage(resolvedPostImage)
                            : AssetImage(resolvedPostImage) as ImageProvider,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                  : const SizedBox.shrink(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.thumb_up, color: fbSecondary),
                    label: CustomText(
                      text: likesCount.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.comment, color: fbSecondary),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: fbSecondary),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.person, color: fbSecondary),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Container(
                    padding: EdgeInsets.only(left: ScreenUtil().setWidth(10)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    width: ScreenUtil().setWidth(330),
                    decoration: BoxDecoration(
                      color: fbLightPrimary.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: fbSecondary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: fbDarkPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
