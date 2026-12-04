import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.name,
    required this.description,
    this.avatarPath = 'assets/images/evans.jpg',
  });

  final String name;
  final String description;
  final String avatarPath;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(12),
        vertical: ScreenUtil().setHeight(6),
      ),
      child: Card(
        margin: EdgeInsets.zero,
        color: Colors.white,
        elevation: 1,
        child: ListTile(
          leading: CircleAvatar(
            radius: ScreenUtil().setSp(20),
            backgroundImage: AssetImage(avatarPath),
          ),
          title: CustomText(
            text: name,
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          subtitle: CustomText(
            text: description,
            fontSize: ScreenUtil().setSp(12),
            color: FB_DARK_PRIMARY,
          ),
          trailing: Icon(
            Icons.more_horiz,
            size: ScreenUtil().setSp(20),
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
