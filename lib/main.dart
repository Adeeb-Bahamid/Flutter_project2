import 'package:example_exel1/excel_file.dart';
import 'package:example_exel1/firebase_helper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Excelfile excelFiles = Excelfile();
  List<Map<String, dynamic>> tableData = [];
  FirebaseHelper helper = FirebaseHelper();
  bool isData = false;
  String? filter = 'All';
  List<String> items = [
    'All',
    'Bags',
    'Electronics',
    'Furniture',
    'Sportswear',
    'Home Appliances',
    'Personal Care'
  ];

  //********Function Selected File********** */
  Future<void> selectExcelFile() async {
    await excelFiles.selectFile();
    setState(() {
      tableData = excelFiles.table;
      helper.upload(tableData);
    });
  }

  Widget startPage() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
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
        //**********Button Selected File*********
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            backgroundColor: Colors.blue,
          ),
          onPressed: () {
            setState(() {
              isData = true;
              selectExcelFile();
            });
          },
          child: const Text(
            'Open',
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget veiwTable() {
    return Expanded(
      child: StreamBuilder(
        stream: helper.getCollection('excelData', 'ID', filter).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something Wrong"));
          }

          if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
            isData = true;
            var docs = snapshot.data!.docs;
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    DataTable(
                      columns: [
                        DataColumn(
                            label: Text(excelFiles.header[0].toString())),
                        DataColumn(
                            label: Text(excelFiles.header[1].toString())),
                        DataColumn(
                            label: Text(excelFiles.header[2].toString())),
                        DataColumn(
                            label: Text(excelFiles.header[3].toString())),
                      ],
                      rows: docs.map(
                        (doc) {
                          var data = doc.data();
                          return DataRow(
                            color: WidgetStateProperty.all(Colors.blue),
                            cells: [
                              DataCell(Text(
                                data[excelFiles.header[0]]?.toString() ?? '',
                                style: const TextStyle(color: Colors.white),
                              )),
                              DataCell(Text(
                                data[excelFiles.header[1]]?.toString() ?? '',
                                style: const TextStyle(color: Colors.white),
                              )),
                              DataCell(Text(
                                data[excelFiles.header[2]]?.toString() ?? '',
                                style: const TextStyle(color: Colors.white),
                              )),
                              DataCell(Text(
                                data[excelFiles.header[3]]?.toString() ?? '',
                                style: const TextStyle(color: Colors.white),
                              )),
                            ],
                          );
                        },
                      ).toList(),
                    ),
                    isData
                        ? Padding(
                            padding: const EdgeInsets.all(5),
                            child: Row(
                              children: [
                                DropdownButton<String>(
                                  padding: const EdgeInsets.all(15),
                                  hint: Text(filter.toString()),
                                  items: items.map((item) {
                                    return DropdownMenuItem(
                                      value: item,
                                      child: Text(item),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      filter = value;
                                    });
                                  },
                                ),
                                const SizedBox(width: 30),
                                //*********Button Delete*******
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      isData = false;
                                    });
                                    helper.deleteCollection('excelData');
                                  },
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 30, vertical: 10),
                                    backgroundColor: Colors.red,
                                  ),
                                  child: const Text(
                                    'Clear',
                                    style: TextStyle(
                                        fontSize: 20, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
              ),
            );
          }
          return Center(child: startPage());
        },
      ),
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
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            veiwTable(),
          ],
        ),
      ),
    );
  }
}
