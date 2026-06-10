import 'dart:io';

File createLocalFile(String path) => File(path);
bool localFileExists(String path) => File(path).existsSync();
