import 'package:flutter/material.dart';

class DTUTAppBar extends StatelessWidget {
  const DTUTAppBar({
    super.key,
    required this.bgColor,
    required this.image,
    required this.subHeading,
    required this.heading,
  });

  final String heading;
  final String subHeading;
  final String image;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: bgColor,
      leading: Image.asset('assets/Images/dtu_times_logo.png'),

      title: Text('D T U  T I M E S', style: TextStyle(color: Colors.white)),
      expandedHeight: 450,
      // floating: true,
      actions: [
        IconButton(
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
          icon: Icon(Icons.menu, size: 35),
          color: Colors.white,
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: Padding(
          padding: EdgeInsets.only(bottom: 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                heading,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subHeading,
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
        background: Container(
          child: Opacity(
            opacity: 0.65,
            child: Image.asset(
              image,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
