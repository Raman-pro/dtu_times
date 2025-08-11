import 'package:dtu_times/Models/Colors.dart';
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class MagazineReader extends StatefulWidget {
  const MagazineReader({super.key,required this.edition,required this.pdfPath});

  final String pdfPath;
  final String edition;

  @override
  State<MagazineReader> createState() => _MagazineReaderState();
}

class _MagazineReaderState extends State<MagazineReader> {
  static const initialPage = 1;
  late PdfController pdfController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    pdfController=PdfController(
      document: PdfDocument.openAsset(widget.pdfPath),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    pdfController.dispose();
    super.dispose();

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppColors.SoftIvory,
        appBar: AppBar(
          backgroundColor: AppColors.DeepForest,
          title: Text('Edition 68', style: TextStyle(color: Colors.white)),
          actions: [
            PdfPageNumber(
              controller: pdfController,
              builder: (_, loadingStae, pageNumber, totalPages) => Container(
                alignment: Alignment.center,
                child: Text(
                  '$pageNumber/${totalPages ?? 0}',
                  style: const TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ),
            SizedBox(width: 30),
          ],
        ),
        body: PdfView(controller: pdfController),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            pdfController.loadDocument(
              PdfDocument.openAsset(widget.pdfPath),
            );
          },
          backgroundColor: AppColors.DeepForest,
          child:const Icon(Icons.loop, color: Colors.white),
        ),
      ),
    );
  }
}
