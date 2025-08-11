import 'package:dtu_times/Widgets/DTUTDrawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../Models/Colors.dart';

class DtuMapScreen extends StatelessWidget {
  const DtuMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final List<Map<String, dynamic>> locations = [
    //   {
    //     "name": "Main Gate",
    //     "loc":[28.745797952849493, 77.11718395945611],
    //     "color": Colors.red
    //   },
    //   {
    //     "name": "Ambedkar Auditorium",
    //     "loc":[28.755964134499973, 77.11641869666857],
    //     "color": Colors.blue
    //   },
    //   {
    //     "name": "Open Air Theatre",
    //     "loc":[28.750036518976916, 77.1176605575838],
    //     "color": Colors.green
    //   },
    //   {
    //     "name": "DTU Library",
    //     "loc":[28.750792736262174, 77.1165733440914],
    //     "color": Colors.orange
    //   },
    // ];

    final List<Map<String, dynamic>> locations = [
      // Main Entrance & Administrative (Based on verified center coordinates)
      {
        "name": "Main Gate",
        "loc": [28.745797952849493, 77.117183959456114],
        "color": Colors.red
      },
      {
        "name": "Administrative Block",
        "loc": [28.748523617425876, 77.116845329871452],
        "color": Colors.purple
      },
      {
        "name": "Vice Chancellor Office",
        "loc": [28.748123451287693, 77.116445892347156],
        "color": Colors.deepPurple
      },
      {
        "name": "Registrar Office",
        "loc": [28.747923368218502, 77.116645660609304],
        "color": Colors.indigo
      },

      // Academic Buildings & Departments
      {
        "name": "Mechanical Engineering Department",
        "loc": [28.749523783563769, 77.116245454893428],
        "color": Colors.teal
      },
      {
        "name": "Computer Engineering Department",
        "loc": [28.750223949701952, 77.115845017369132],
        "color": Colors.cyan
      },
      {
        "name": "Electronics & Communication Department",
        "loc": [28.749823866632761, 77.115645249106984],
        "color": Colors.lightBlue
      },
      {
        "name": "Civil Engineering Department",
        "loc": [28.748823534356328, 77.115945786631280],
        "color": Colors.brown
      },
      {
        "name": "Electrical Engineering Department",
        "loc": [28.749323700494511, 77.115445349106984],
        "color": Colors.amber
      },
      {
        "name": "Engineering Physics Department",
        "loc": [28.750523032770944, 77.115245580844836],
        "color": Colors.lime
      },
      {
        "name": "Mathematics Department",
        "loc": [28.749123617425876, 77.116845329871452],
        "color": Colors.lightGreen
      },
      {
        "name": "Applied Chemistry Department",
        "loc": [28.748723451287693, 77.117245767395748],
        "color": Colors.yellow
      },
      {
        "name": "Biotechnology Department",
        "loc": [28.751023198909127, 77.115045812582688],
        "color": Colors.green
      },
      {
        "name": "Management Studies Department",
        "loc": [28.747523202080219, 77.117445329871452],
        "color": Colors.orange
      },
      {
        "name": "Environmental Engineering Department",
        "loc": [28.750823115840453, 77.114845375058392],
        "color": Colors.teal
      },
      {
        "name": "Production & Industrial Engineering Department",
        "loc": [28.749623866632761, 77.115745017369132],
        "color": Colors.blueGrey
      },

      // East Campus
      {
        "name": "East Campus",
        "loc": [28.752523365047310, 77.114245137534096],
        "color": Colors.deepOrange
      },
      {
        "name": "East Campus Canteen",
        "loc": [28.752723448116501, 77.114445905796244],
        "color": Colors.red
      },

      // Auditoriums & Halls
      {
        "name": "Ambedkar Auditorium",
        "loc": [28.755964134499973, 77.116418696668574],
        "color": Colors.blue
      },
      {
        "name": "Open Air Theatre",
        "loc": [28.750036518976916, 77.117660557583801],
        "color": Colors.green
      },
      {
        "name": "Seminar Hall Complex",
        "loc": [28.751223282978677, 77.116445892347156],
        "color": Colors.purple
      },
      {
        "name": "Conference Hall",
        "loc": [28.748323534356328, 77.116945767395748],
        "color": Colors.indigo
      },

      // Library & Learning Centers
      {
        "name": "DTU Library",
        "loc": [28.750792736262174, 77.116573344091401],
        "color": Colors.orange
      },
      {
        "name": "Central Library Reading Room",
        "loc": [28.750992819331365, 77.116373575829252],
        "color": Colors.deepOrange
      },
      {
        "name": "Digital Library",
        "loc": [28.750592653193182, 77.116773112353549],
        "color": Colors.amber
      },

      // Boys Hostels (North-East Campus Area)
      {
        "name": "Sir Visvesvaraya Hostel (Boys)",
        "loc": [28.753523531185503, 77.113845637534096],
        "color": Colors.blue
      },
      {
        "name": "Sir C.V. Raman Hostel (Boys)",
        "loc": [28.754023697323686, 77.113445200009800],
        "color": Colors.lightBlue
      },
      {
        "name": "Aryabhatta Hostel (Boys)",
        "loc": [28.754523863461869, 77.113045762485504],
        "color": Colors.cyan
      },
      {
        "name": "Homi Jahangir Bhabha Hostel (Boys)",
        "loc": [28.755023029600052, 77.112645324961208],
        "color": Colors.teal
      },
      {
        "name": "Sir J.C. Bose Hostel (Boys)",
        "loc": [28.753023365047320, 77.114245137534096],
        "color": Colors.indigo
      },
      {
        "name": "Varahmihira Hostel (Boys)",
        "loc": [28.752523198909137, 77.114645575058392],
        "color": Colors.purple
      },
      {
        "name": "Bhaskaracharya Hostel (Boys)",
        "loc": [28.752023032770954, 77.115045012582688],
        "color": Colors.deepPurple
      },
      {
        "name": "Dr. APJ Abdul Kalam Hostel (Boys AC)",
        "loc": [28.751523866632771, 77.115445450106984],
        "color": Colors.red
      },
      {
        "name": "Chandragupta Hostel (Boys)",
        "loc": [28.754723946392560, 77.112245887437012],
        "color": Colors.brown
      },

      // Girls Hostels (South-West Campus Area)
      {
        "name": "Sister Nivedita Hostel (Girls)",
        "loc": [28.747023035941727, 77.118245204919836],
        "color": Colors.pink
      },
      {
        "name": "Kalpana Chawla Hostel (Girls)",
        "loc": [28.746523869803544, 77.118645642444132],
        "color": Colors.purple
      },
      {
        "name": "Virangana Lakshmibai Hostel (Girls)",
        "loc": [28.746023703665361, 77.119045079968428],
        "color": Colors.deepPurple
      },
      {
        "name": "Savitribai Phule Hostel (Girls)",
        "loc": [28.745523537527178, 77.119445517492724],
        "color": Colors.indigo
      },
      {
        "name": "Kasturba Gandhi Hostel (Girls)",
        "loc": [28.747523202080219, 77.117845767395540],
        "color": Colors.red
      },
      {
        "name": "Rani Durgavati Hostel (Girls)",
        "loc": [28.747223118941536, 77.118045535657688],
        "color": Colors.orange
      },

      // Sports Facilities
      {
        "name": "Sports Complex",
        "loc": [28.751823949701952, 77.114045575058392],
        "color": Colors.green
      },
      {
        "name": "Swimming Pool",
        "loc": [28.751623866632761, 77.113845806796244],
        "color": Colors.blue
      },
      {
        "name": "Basketball Court",
        "loc": [28.751423783563570, 77.113645038534096],
        "color": Colors.orange
      },
      {
        "name": "Football Ground",
        "loc": [28.752223115840453, 77.113245601009800],
        "color": Colors.green
      },
      {
        "name": "Cricket Ground",
        "loc": [28.753223448116501, 77.112845163485504],
        "color": Colors.brown
      },
      {
        "name": "Tennis Courts",
        "loc": [28.751223199909127, 77.114245137534096],
        "color": Colors.yellow
      },
      {
        "name": "Badminton Courts",
        "loc": [28.751023033770944, 77.114445905796244],
        "color": Colors.lime
      },
      {
        "name": "Volleyball Courts",
        "loc": [28.750823867632761, 77.114645674058392],
        "color": Colors.lightBlue
      },
      {
        "name": "Gymnasium",
        "loc": [28.751723866632761, 77.114145137534096],
        "color": Colors.grey
      },

      // Canteens & Food Courts
      {
        "name": "Main Canteen",
        "loc": [28.749823783563769, 77.116245454893428],
        "color": Colors.red
      },
      {
        "name": "Boys Hostel Canteen",
        "loc": [28.753723614254994, 77.113645038534096],
        "color": Colors.orange
      },
      {
        "name": "Girls Hostel Canteen",
        "loc": [28.746723952872735, 77.118445410706280],
        "color": Colors.pink
      },
      {
        "name": "Faculty Club",
        "loc": [28.748623617425876, 77.116545123609008],
        "color": Colors.brown
      },
      {
        "name": "Amul Parlour",
        "loc": [28.750123949701952, 77.116045579844836],
        "color": Colors.blue
      },
      {
        "name": "Tea Point",
        "loc": [28.749723700494511, 77.116345892347156],
        "color": Colors.green
      },
      {
        "name": "Juice Corner",
        "loc": [28.750323032770944, 77.115945786631280],
        "color": Colors.orange
      },
      {
        "name": "Snacks Counter",
        "loc": [28.749623617425876, 77.116445454893428],
        "color": Colors.yellow
      },

      // Medical & Health
      {
        "name": "Medical Center",
        "loc": [28.748423534356328, 77.117045204919836],
        "color": Colors.red
      },
      {
        "name": "Pharmacy",
        "loc": [28.748223451287693, 77.117245767395748],
        "color": Colors.green
      },
      {
        "name": "Ambulance Station",
        "loc": [28.748623617425876, 77.116845329871452],
        "color": Colors.red
      },

      // Technical Facilities
      {
        "name": "Computer Center",
        "loc": [28.750623032770944, 77.115845017369132],
        "color": Colors.blue
      },
      {
        "name": "Central Workshop",
        "loc": [28.748923617425876, 77.116145017369132],
        "color": Colors.grey
      },
      {
        "name": "Engineering Workshop",
        "loc": [28.749423700494511, 77.115845017369132],
        "color": Colors.blueGrey
      },
      {
        "name": "Research Labs Complex",
        "loc": [28.750423949701952, 77.115645249106984],
        "color": Colors.purple
      },
      {
        "name": "Innovation Hub",
        "loc": [28.750223866632761, 77.115545811582688],
        "color": Colors.orange
      },

      // Banking & Services
      {
        "name": "SBI Bank Branch",
        "loc": [28.748123368218502, 77.117345329871452],
        "color": Colors.blue
      },
      {
        "name": "ATM Center",
        "loc": [28.748023285149319, 77.117445767395748],
        "color": Colors.green
      },
      {
        "name": "Post Office",
        "loc": [28.748523451287693, 77.117145642444132],
        "color": Colors.red
      },
      {
        "name": "Stationery Shop",
        "loc": [28.749123534356328, 77.116745767395748],
        "color": Colors.orange
      },
      {
        "name": "Xerox Center",
        "loc": [28.749023451287693, 77.116845329871452],
        "color": Colors.grey
      },

      // Utilities & Maintenance
      {
        "name": "Security Office",
        "loc": [28.746123537527178, 77.117745329871452],
        "color": Colors.red
      },
      {
        "name": "Fire Station",
        "loc": [28.746323620596369, 77.117545561609304],
        "color": Colors.red
      },
      {
        "name": "Electrical Substation",
        "loc": [28.752123032770944, 77.113445200009800],
        "color": Colors.yellow
      },
      {
        "name": "Water Treatment Plant",
        "loc": [28.753123365047320, 77.112245887437012],
        "color": Colors.blue
      },
      {
        "name": "Waste Management Center",
        "loc": [28.753323448116501, 77.112045119174864],
        "color": Colors.green
      },

      // Transport & Parking
      {
        "name": "Main Parking Area",
        "loc": [28.746823786734544, 77.117945892347156],
        "color": Colors.grey
      },
      {
        "name": "Faculty Parking",
        "loc": [28.748223368218502, 77.116745767395748],
        "color": Colors.blueGrey
      },
      {
        "name": "Bus Stop",
        "loc": [28.745923454458627, 77.117645329871452],
        "color": Colors.blue
      },
      {
        "name": "Auto Stand",
        "loc": [28.745723371389444, 77.117845098133600],
        "color": Colors.yellow
      },

      // Faculty & Staff Quarters
      {
        "name": "Faculty Quarters Type-I",
        "loc": [28.747723285149319, 77.118745767395748],
        "color": Colors.brown
      },
      {
        "name": "Faculty Quarters Type-II",
        "loc": [28.747923368218502, 77.118945535657896],
        "color": Colors.brown
      },
      {
        "name": "Faculty Quarters Type-III",
        "loc": [28.748123451287693, 77.119145303920044],
        "color": Colors.brown
      },
      {
        "name": "Staff Quarters",
        "loc": [28.747323202080219, 77.119345072182192],
        "color": Colors.grey
      },
      {
        "name": "Guest House",
        "loc": [28.748823534356328, 77.117745329871452],
        "color": Colors.purple
      },

      // Gardens & Open Spaces
      {
        "name": "Central Garden",
        "loc": [28.749323617425876, 77.116545123609008],
        "color": Colors.green
      },
      {
        "name": "Rose Garden",
        "loc": [28.748923534356328, 77.116945204919836],
        "color": Colors.pink
      },
      {
        "name": "Meditation Park",
        "loc": [28.750723116770944, 77.115445450106984],
        "color": Colors.lightGreen
      },
      {
        "name": "Students Common Area",
        "loc": [28.750323949701952, 77.116145017369132],
        "color": Colors.orange
      },
    ];

    return MaterialApp(
      home: Scaffold(
        drawer: DTUTDrawer(),
        appBar: AppBar(
          // title: TextAlign('DTU AI BOT'),
          backgroundColor: AppColors.EmeraldGreen,
          leading: Image.asset('assets/Images/dtu_times_logo.png'),
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              'D T U  T I M E S',
              style: TextStyle(color: Colors.white),
            ),
            background: Opacity(
              opacity: 0.65,
              child: Image.asset(
                'assets/Images/DTU_Background.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          actions: [
            Builder(
              builder: (context) {
                return IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: Icon(Icons.menu, color: Colors.white),
                );
              },
            ),
          ],
        ),
        body: FlutterMap(
          options: MapOptions(
              initialCenter: LatLng(28.7499, 77.1170), initialZoom: 18),
          children: [
            TileLayer(
              urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              userAgentPackageName: 'com.example.dtu_map',
            ),
            MarkerLayer(
              markers: locations.map((loc) {
                return Marker(
                  point: LatLng(loc["loc"][0],loc["loc"][1]),
                  width: 120,
                  height: 60,
                  child: Builder(
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) =>
                                  AlertDialog(
                                    title: Text(loc["name"]),
                                    content: Text(
                                      "This is ${loc["name"]} in DTU campus.",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("Close"),
                                      ),
                                    ],
                                  ),);
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black26, blurRadius: 3),
                                  ],
                                ),
                                child: Text(
                                  loc["name"],
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Icon(Icons.location_pin, color: loc["color"],
                                  size: 36),
                            ],
                          ),
                        );
                      }
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
