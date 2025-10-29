// file_explorer_service.dart
// Basit dosya listeleme. (dart:io ve path_provider kullanır)
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FileExplorerService {
  Future<List<FileSystemEntity>> getDirectoryContents(String path) async {
    final Directory directory = Directory(path);
    if (await directory.exists()) {
      print("$path dizini içeriği listeleniyor...");
      return directory.listSync().toList();
    }
    print("$path dizini bulunamadı.");
    return [];
  }
  // Silme, kopyalama, taşıma gibi metodlar daha sonra eklenecek.
  static final _instance = FileExplorerService._internal();
  factory FileExplorerService() => _instance;
  FileExplorerService._internal();
}
final fileExplorerServiceProvider = Provider((ref) => FileExplorerService());