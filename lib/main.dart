import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rust_example/src/rust/api/simple.dart';
import 'package:flutter_rust_example/src/rust/frb_generated.dart';

Future<void> main() async {
  await RustLib.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  FilePickerResult? _image;
  Uint8List? _webp;

  int? _readMs;
  int? _convertMs;

  Future<void> _pickImage() async {
    final image = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true, // 가능하면 true
    );
    if (image == null) return;

    setState(() {
      _image = image;
    });

    final file = image.files.first;

    // 1) 변환 시간
    final convSw = Stopwatch()..start();

    // var webp = await FlutterImageCompress.compressWithFile(
    //   file.path!,
    //   quality: 75,
    //   format: CompressFormat.webp,
    //   minWidth: 4000,
    //   minHeight: 6000,
    // );
    var webp = await convertToWebpFromPath(
      path: file.path!,
      quality: 75,
      lossless: false,
      maxWidth: 4000,
      maxHeight: 6000,
    );
    convSw.stop();

    print('time: ${convSw.elapsedMilliseconds}ms');

    setState(() {
      _webp = webp;

      _convertMs = convSw.elapsedMilliseconds;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('flutter_rust_bridge quickstart')),
        body: Center(
          child: Column(
            children: [
              Text('Action: Call Rust `greet("Tom")`\nResult: `${greet(name: "Tom")}`'),
              Text('Action: Call Rust `add(1, 2)`\nResult: `${add(a: 1, b: 2)}`'),
              ElevatedButton(
                onPressed: () async {
                  await _pickImage();
                  setState(() {});
                },
                child: Text('Pick Image'),
              ),

              if (_webp != null) Image.memory(_webp!, width: 400, height: 400),
              if (_readMs != null || _convertMs != null) Text('변환: ${_convertMs ?? "-"} ms'),
              if (_webp != null) Text('${_webp!.length} bytes'),
              if (_image != null) Text(_image!.files.first.name),
            ],
          ),
        ),
      ),
    );
  }
}
