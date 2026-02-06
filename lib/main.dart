import 'package:example_exel1/excel_file.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Excelfile excelFiles = Excelfile();
  List<List<dynamic>> tableData = [];

  Future<void> selectExcelFile() async {
    await excelFiles.selectFile();
    setState(() {
      tableData = excelFiles.table;
    });
  }

  Widget display() {
    if (tableData.isEmpty) {
      return sartPage();
    } else {
      return veiwTable();
    }
  }

  Widget veiwTable() {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
        itemCount: tableData.length,
        itemBuilder: (context, index) {
          return ListTile(
            tileColor: Colors.black,
            minTileHeight: 0.0,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            minVerticalPadding: 0,
            horizontalTitleGap: 3.0,
            leading: Container(
              width: 70,
              height: 50,
              padding:
                  const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
              color: index == 0
                  ? Colors.blue
                  : index.isEven
                      ? Colors.lightBlue
                      : Colors.lightBlueAccent,
              child: Text(
                tableData[index][0].toString(),
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
            ),
            title: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
              width: 30,
              height: 50,
              color: index == 0
                  ? Colors.blue
                  : index.isEven
                      ? Colors.lightBlueAccent
                      : Colors.lightBlue,
              child: Text(
                tableData[index][1].toString(),
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
            ),
            trailing: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
              width: 135,
              height: 50,
              color: index == 0
                  ? Colors.blue
                  : index.isEven
                      ? Colors.lightBlue
                      : Colors.lightBlueAccent,
              child: Text(
                textAlign: TextAlign.center,
                '${tableData[index][2].toString()}\$',
                style: const TextStyle(fontSize: 14, color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget sartPage() {
    return Column(
      children: [
        Text(
          'Please Choose An Excel File!',
          style: TextStyle(fontSize: 20, color: Colors.grey[600]),
        ),
        const SizedBox(height: 16),
        Icon(
          Icons.insert_drive_file,
          color: Colors.grey[600],
          size: 50,
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              backgroundColor: Colors.blue),
          onPressed: selectExcelFile,
          child: const Text(
            'Open',
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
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
              display(),
            ],
          ),
        ),
      ),
    );
  }
}
