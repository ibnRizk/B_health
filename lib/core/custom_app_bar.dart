import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget? title;
  final List<Widget>? actions;
  final bool centerTitle;
  final bool showBackButton;
  final Widget? leading;
  final PreferredSizeWidget? bottom;
  final double? toolBarHeight;
  final Color? backgroundColor;

  const CustomAppBar({
    super.key,
    this.title,
    this.actions,
    this.centerTitle = true,
    this.showBackButton = true,
    this.leading,
    this.bottom,
    this.toolBarHeight,
    this.backgroundColor,
  });

  CustomAppBar.withStringTitle({
    super.key,
    required String title,
    this.actions,
    this.centerTitle = true,
    this.showBackButton = true,
    this.leading,
    this.bottom,
    this.toolBarHeight,
    this.backgroundColor,
  }) : title = Text(
         title,
         style: TextStyle(
           fontSize: 14,
           fontWeight: FontWeight.bold,
           color: Colors.black,
         ),
       );

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title,
      backgroundColor: backgroundColor ?? Colors.white,
      centerTitle: centerTitle,
      elevation: 0,
      actions: actions,
      automaticallyImplyLeading: showBackButton,
      leading: leading,
      bottom: bottom,
      toolbarHeight: toolBarHeight,
      titleSpacing: 0,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    bottom == null
        ? kToolbarHeight
        : kToolbarHeight + bottom!.preferredSize.height,
  );
}
