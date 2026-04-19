import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_excel/excel.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:file_picker/file_picker.dart';

class Excelfile {
  List<Map<String, dynamic>> table = [];
  List<String> header = ['ID' , 'Product', 'Category', 'Price'];
  FilePickerResult? result;
  File? file;
  late Excel _excelFile;
  late Sheet sheet;

  Future<void> readExcelFile(String filePath) async {
    var status = await Permission.storage.status;

    if (!status.isGranted) {
      await Permission.storage.request();
    }
    var bytes = File(filePath).readAsBytesSync();
    _excelFile = Excel.decodeBytes(bytes);
    sheet = _excelFile.tables.values.first;
  }

  Future<void> selectFile() async {
    result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls'],
      initialDirectory: '/storage/emulated/0/Documents/',
    );
    if (result != null) {
      if (!kIsWeb) {
        file = File(result!.files.single.path!);
        await readExcelFile(file!.path);
        table = data;
      }
    }
  }

  List<Map<String, dynamic>> get data {
    //Headers
    header = sheet.rows.first.map((e) => e?.value.toString() ?? '').toList();
    //Table To List Of Map
    List<Map<String, dynamic>> tableData = [];
    for (var i = 1; i < sheet.rows.length; i++) {
      var row = sheet.rows[i];
      Map<String, dynamic> rowData = {};
      for (var j = 0; j < header.length; j++) {
        rowData[header[j]] = row[j]?.value;
      }
      tableData.add(rowData);
    }
    return tableData;
  }
}
