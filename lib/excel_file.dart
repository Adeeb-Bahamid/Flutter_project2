import 'dart:io';
import 'package:flutter_excel/excel.dart';
import 'package:permission_handler/permission_handler.dart';

class Excelfile {
  Excel? _excelFile;
  readExcelFile(String filePath) async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    } else {
      var bytes = File(filePath).readAsBytesSync();
      _excelFile = Excel.decodeBytes(bytes);
    }
    return _excelFile;
  }

  get sheet {
    return _excelFile!.tables.keys;
  }
}
