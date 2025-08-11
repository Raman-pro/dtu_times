import 'package:dtu_times/Models/Colors.dart';
import 'package:dtu_times/Widgets/DTUTDrawer.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';



class AIBotScreen extends StatefulWidget {
  const AIBotScreen({super.key});

  @override
  State<AIBotScreen> createState() => _AIBotScreenState();
}

class _AIBotScreenState extends State<AIBotScreen> {
  late WebViewController webViewController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted) // allow JS
      ..loadRequest(Uri.parse('https://cdn.botpress.cloud/webchat/v3.2/shareable.html?configUrl=https://files.bpcontent.cloud/2025/08/10/04/20250810042831-57PYQTEI.json')); // bot URL

  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    void dispose() {
      super.dispose();
    }

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        drawer: DTUTDrawer(),
        appBar: AppBar(
          // title: TextAlign('DTU AI BOT'),
          backgroundColor: AppColors.EmeraldGreen,
          leading: Image.asset('assets/Images/dtu_times_logo.png'),
          flexibleSpace: FlexibleSpaceBar(
            title: Text('D T U  T I M E S',style: TextStyle(color: Colors.white),),
            background: Opacity(opacity:0.65,child: Image.asset('assets/Images/DTU_Background.jpg',fit: BoxFit.cover,)),
          ),
          actions: [
            Builder(
              builder: (context) {
                return IconButton(onPressed: (){
                  Scaffold.of(context).openDrawer();
                }, icon: Icon(Icons.menu,color: Colors.white,));
              }
            )
          ],
        ),
        body: WebViewWidget(controller: webViewController),
      ),
    );
  }
}
