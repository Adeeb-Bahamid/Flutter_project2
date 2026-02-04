import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'FilesText.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController _note = TextEditingController();
  TextEditingController filename = TextEditingController();
  FilePickerResult? result;
  String? file;

  FilesText filesText = FilesText();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('data'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              TextField(
                controller: _note,
                decoration: const InputDecoration(
                  labelText: 'Enter nots',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: filename,
                decoration: const InputDecoration(
                  labelText: 'File Name',
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      filesText.newFile(filename.text, _note.text);
                      setState(() {});
                    },
                    child: const Text('Create New File'),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        result = await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: ['txt'],
                        );
                        if (!kIsWeb) {
                          String path = result!.files.single.path!;
                          File file = File(path!);
                          String newPath =
                              '/storage/emulated/0/Documents/${result!.files.single.name}';
                          File permanentFile = await file.copy(newPath);
                        }
                      } catch (_) {}
                    },
                    child: const Text('Open File on Save'),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () async {
                  try {
                    if (result != null) {
                      if (!kIsWeb) {
                        file = result!.files.single.path!;
                        filesText.openFile(file!);
                      }
                    }
                  } catch (_) {}
                },
                child: const Text('Open'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
