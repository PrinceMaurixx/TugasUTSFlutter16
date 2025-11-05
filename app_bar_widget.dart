import 'package:flutter/material.dart';
import 'icon_widget.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;

  const AppBarWidget({Key? key, required this.title, this.onBack}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue[600],
      elevation: 8,
      leading: onBack != null
          ? IconButton(
              icon: AppIcons.back(color: Colors.white),
              onPressed: onBack,
            )
          : null,
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}
