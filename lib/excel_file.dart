import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_excel/excel.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:file_picker/file_picker.dart';

class Excelfile {
  List<List<dynamic>> table = [];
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

  List<List<dynamic>> get data {
    List<List<dynamic>> tableData = [];
    for (var row in sheet.rows) {
      List<dynamic> rowData = [];
      for (var cell in row) {
        rowData.add(cell?.value);
      }
      tableData.add(rowData);
    }
    return tableData;
  }
}
