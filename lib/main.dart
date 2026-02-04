import 'dart:io';
import 'package:example_exel1/excel_file.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  FilePickerResult? result;
  File? file;
  Excelfile? excelFile;
  List<String> table = [];

  void getTable() {
    for (var item in excelFile!.sheet) {
      table = item;
    }
  }

  void selectFile() async {
    result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls'],
      initialDirectory: 'storage/emulated/0/Documents/',
    );
    if (result != null) {
      if (!kIsWeb) {
        file = File(result!.files.single.path!);
        excelFile!.readExcelFile(file!.path);
        getTable();
      }
    }
  }

  Widget displayData() {
    if (result == null) {
      return Column(
        children: [
          Text(
            'Please Choose An Excel File!',
            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
          const SizedBox(height: 16),
          Icon(
            Icons.insert_drive_file,
            color: Colors.grey[600],
            size: 40,
          ),
        ],
      );
    } else {
      return Column(
        children: [
          // ListView.builder(itemBuilder: itemBuilder)
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Example Read File Excel',
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              displayData(),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: selectFile,
                child: const Text('Open'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
