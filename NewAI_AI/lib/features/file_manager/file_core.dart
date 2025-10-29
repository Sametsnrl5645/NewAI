import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class FileManagerCore {
  // 📁 Dosya türleri
  static const Map<String, List<String>> fileTypes = {
    'audio': ['mp3', 'wav', 'aac', 'flac', 'm4a', 'ogg'],
    'video': ['mp4', 'avi', 'mkv', 'mov', 'wmv', 'flv'],
    'image': ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'],
    'document': ['pdf', 'doc', 'docx', 'txt', 'xls', 'ppt'],
    'apk': ['apk'],
  };
  
  // 🔐 İzin kontrolü
  static Future<bool> requestStoragePermission() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
    }
    return status.isGranted;
  }
  
  // 📂 Kök dizinleri getir
  static Future<List<Directory>> getRootDirectories() async {
    List<Directory> directories = [];
    
    try {
      // İç depolama
      Directory internal = await getApplicationDocumentsDirectory();
      directories.add(internal);
      
      // Dış depolama (SD kart)
      if (Platform.isAndroid) {
        Directory? external = await getExternalStorageDirectory();
        directories.add(external);
              
        // Diğer olası dizinler
        List<Directory>? externalDirs = await getExternalStorageDirectories();
        directories.addAll(externalDirs);
            }
    } catch (e) {
      print('Dizin hatası: $e');
    }
    
    return directories;
  }
  
  // 📄 Dizindeki dosyaları listele
  static Future<List<FileSystemEntity>> listFiles(String path) async {
    try {
      Directory dir = Directory(path);
      List<FileSystemEntity> entities = await dir.list().toList();
      
      // Sırala: önce dizinler, sonra dosyalar
      entities.sort((a, b) {
        if (a is Directory && b is! Directory) return -1;
        if (a is! Directory && b is Directory) return 1;
        return a.path.compareTo(b.path);
      });
      
      return entities;
    } catch (e) {
      print('Dosya listeleme hatası: $e');
      return [];
    }
  }
  
  // 🔍 Dosya türünü belirle
  static String getFileType(String path) {
    String extension = path.split('.').last.toLowerCase();
    
    for (String type in fileTypes.keys) {
      if (fileTypes[type]!.contains(extension)) {
        return type;
      }
    }
    
    return 'unknown';
  }
  
  // 📊 Dosya boyutu formatı
  static String formatFileSize(int bytes) {
    if (bytes <= 0) return "0 B";
    
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    int i = (log(bytes) / log(1024)).floor();
    
    return '${(bytes / pow(1024, i)).toStringAsFixed(1)} ${suffixes[i]}';
  }
  
  // 🗑️ Dosya sil
  static Future<bool> deleteFile(String path) async {
    try {
      File file = File(path);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      print('Silme hatası: $e');
      return false;
    }
  }
  
  // 📋 Dosya kopyala
  static Future<bool> copyFile(String source, String destination) async {
    try {
      File sourceFile = File(source);
      await sourceFile.copy(destination);
      return true;
    } catch (e) {
      print('Kopyalama hatası: $e');
      return false;
    }
  }
  
  // ✏️ Dosya yeniden adlandır
  static Future<bool> renameFile(String oldPath, String newName) async {
    try {
      File file = File(oldPath);
      String newPath = '${file.parent.path}/$newName';
      await file.rename(newPath);
      return true;
    } catch (e) {
      print('Yeniden adlandırma hatası: $e');
      return false;
    }
  }
  
  // 📥 APK yükleme
  static Future<void> installApk(String apkPath) async {
    if (Platform.isAndroid) {
      // APK yükleme işlemi
      print('APK yükleniyor: $apkPath');
      // Gerçek uygulamada package_installer kullanılacak
    }
  }
}