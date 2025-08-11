import 'package:dtu_times/Models/Colors.dart';
import 'package:flutter/material.dart';
import 'package:dtu_times/Widgets/DTUT_AppBar.dart';
import 'package:dtu_times/Widgets/DTUTDrawer.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppColors.SoftIvory,
        drawer: DTUTDrawer(),
        body: CustomScrollView(
          slivers: [
            DTUTAppBar(
              heading: 'For DTU Times',
              subHeading: 'To make me part of the society as a developer.',
              image: 'assets/Images/DTU_Background.jpg',
              bgColor: AppColors.EmeraldGreen,
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverToBoxAdapter(
              child: Text(
                'App Features',
                style: TextStyle(
                  color: AppColors.CharcoalGrey,
                  fontWeight: FontWeight.bold,
                  fontSize: 35,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(left: 20),
                child: SizedBox(
                  height: 500,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      CardHomeScreen(
                        imagePath: 'assets/Images/DtuAiBot.png',
                        title: 'DTU AI Bot',
                        desc:
                            'This is AI Bot specially trained on DTU data to answer your any querry related to DTU.',
                      ),

                      CardHomeScreen(
                        imagePath: 'assets/Images/DtuEdition.png',
                        title: 'DTU Magazine Editions',
                        desc:
                            'This is a section to display all the magazines currently I have implemented it offline due to lack of time but later on it can be stored in some database so that it can be updated whenever we want.',
                      ),

                      CardHomeScreen(
                        imagePath: 'assets/Images/DtuMap.png',
                        title: 'The DTU Map',
                        desc:
                            'This is DTU map marked with almost every location of DTU with brief description about it.',
                      ),
                      CardHomeScreen(
                        imagePath: 'assets/Images/DtuMagazine.png',
                        title: 'The Inbuilt PDF Reader',
                        desc:
                            'This is an inbuilt pdf reader inside the app with implemented horizontal slide feature',
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 40)),

            SliverToBoxAdapter(
              child: Text(
                'About Me',
                style: TextStyle(
                  color: AppColors.CharcoalGrey,
                  fontWeight: FontWeight.bold,
                  fontSize: 35,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(padding:EdgeInsets.symmetric(horizontal: 30,vertical: 20),child: Text('My name is Ramanjot Singh, and I am a recent graduate of DTU. I am writing to express my interest in a developer position at DTU Times. I have been actively engaged in web and app development for the past four to five years, and I possess a strong understanding of various relevant technologies. I am confident that my skills and experience make me a suitable candidate for this role.',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),)),
            ),


          ],
        ),
      ),
    );
  }
}

class CardHomeScreen extends StatelessWidget {
  const CardHomeScreen({
    super.key,
    required this.imagePath,
    required this.title,
    required this.desc,
  });

  final String imagePath;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(left: 10, right: 20),
      child: SizedBox(
        width: 300,
        child: Column(
          children: [
            Image.asset(imagePath, width: 300, height: 300, fit: BoxFit.cover),
            SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Padding(padding: const EdgeInsets.all(8.0), child: Text(desc)),
          ],
        ),
      ),
    );
  }
}
