import 'package:dtu_times/Models/Colors.dart';
import 'package:dtu_times/Screens/DTU_Map_Screen.dart';
import 'package:dtu_times/Screens/EDITIONS_Screen.dart';
import 'package:dtu_times/Screens/The_DTU_AI_Bot.dart';
import 'package:dtu_times/main.dart';
import 'package:flutter/material.dart';

class DTUTDrawer extends StatelessWidget {
  const DTUTDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.EmeraldGreen,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(height: 70),
          ListTile(
            title: const Text(
              'Home',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyApp())
              );
            },
          ),
          ListTile(
            title: const Text(
              'DTU Map',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DtuMapScreen())
              );
            },
          ),

          ListTile(
            title: const Text(
              'EDITIONS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EditionsScreen()),
              );
            },
          ),
          ListTile(
            title: const Text(
              'The DTU AI Bot',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AIBotScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
