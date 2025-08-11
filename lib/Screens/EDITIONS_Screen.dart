import 'package:dtu_times/Screens/DTU_Magazine_reader.dart';
import 'package:flutter/material.dart';

import '../Models/Colors.dart';
import '../Widgets/DTUTDrawer.dart';
import '../Widgets/DTUT_AppBar.dart';

class EditionsScreen extends StatelessWidget {
  const EditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppColors.SoftIvory,
        drawer: DTUTDrawer(),
        body: Builder(
          builder: (context) {
            return CustomScrollView(
              slivers: [
                DTUTAppBar(
                  heading: 'Editions',
                  subHeading: 'Come, take a trip down the memory lane of DTU',
                  image: 'assets/Images/DTU_Background_Edition.jpg',
                  bgColor: AppColors.EmeraldGreen,
                ),
                SliverToBoxAdapter(
                  child: SizedBox(height: 30,),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 15),
                    child: Column(
                      children: [
                        Text('Whatever happens in DTU, stays in DTU Times',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500),textAlign: TextAlign.center,),
                        Text('Visit the stories of yore preserved by us with an integration of art, fiction, imagination and satire as we rewind the clock of DTU to whichever era you wish to witness today.',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w300),textAlign: TextAlign.center,),
                      ],
                    ),
                  ),
                ),
                MagazineContainer(image: 'assets/Images/edition-68.png',pdfPath: 'assets/Magazines/Ed68.pdf',edition: 'Edition 68',),
                MagazineContainer(image: 'assets/Images/edition-67.png',pdfPath: 'assets/Magazines/Ed67.pdf',edition: 'Edition 67',),

              ],
            );
          },
        ),
      ),
    );
  }
}

class MagazineContainer extends StatelessWidget {

  const MagazineContainer({
    super.key,
    required this.image,
    required this.edition,
    required this.pdfPath,
  });
  final String image;
  final String pdfPath;
  final String edition;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton(onPressed:(){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MagazineReader(edition: edition,pdfPath: pdfPath)),
          );
        },child: ClipRRect(borderRadius:BorderRadius.circular(10),child: Image.asset(image))),
      ),
    );
  }
}
