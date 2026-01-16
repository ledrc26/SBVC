import 'package:flutter/material.dart';

class AppCardWidget extends StatelessWidget {
  final Widget child;
  final Color headerColor;
  final double headerHeight;
  final double radius;
  final EdgeInsetsGeometry padding;
  final Decoration decoration;

  const AppCardWidget({
    super.key,
    required this.child,
    this.decoration = const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFFDE6601),
          Color(0xFFEE0000),
        ],
        begin: Alignment.centerRight,
        end: Alignment.centerLeft,
      ),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(18),
        topRight: Radius.circular(18),
      ),
    ),
    this.headerColor = Colors.black,
    this.headerHeight = 25,
    this.radius = 18,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxWidth: 600),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.black.withAlpha(25)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(13),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(height: headerHeight, decoration: decoration,),
              Padding(padding: padding, child: child,),
            ],
          ),
        );
      },
    );
  }
}