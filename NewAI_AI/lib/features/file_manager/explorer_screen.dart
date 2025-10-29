import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class FileExplorerScreen extends StatefulWidget {
  @override
  _FileExplorerScreenState createState() => _FileExplorerScreenState();
}

class _FileExplorerScreenState extends State<FileExplorerScreen> {
  List<FileSystemEntity> _files = [];
  String _currentPath = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeExplorer();
  }

  Future<void> _initializeExplorer() async {
    bool hasPermission = await FileManagerCore.requestStoragePermission();
    
    if (hasPermission) {
      List<Directory> roots = await FileManagerCore.getRootDirectories();
      if (roots.isNotEmpty) {
        _currentPath = roots.first.path;
        await _loadFiles(_currentPath);
      }
    }
    
    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _loadFiles(String path) async {
    setState(() {
      _isLoading = true;
    });

    List<FileSystemEntity> files = await FileManagerCore.listFiles(path);
    
    setState(() {
      _files = files;
      _currentPath = path;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dosya Yöneticisi'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () => _loadFiles(_currentPath),
          ),
          IconButton(
            icon: Icon(Icons.sort),
            onPressed: _showSortOptions,
          ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Yol gösterici
                _buildPathIndicator(),
                
                // Dosya listesi
                Expanded(
                  child: _buildFileList(),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showNewFolderDialog,
        child: Icon(Icons.create_new_folder),
        tooltip: 'Yeni Klasör',
      ),
    );
  }

  Widget _buildPathIndicator() {
    return Container(
      padding: EdgeInsets.all(8),
      color: Colors.grey[100],
      child: Row(
        children: [
          Icon(Icons.folder_open, color: Colors.blue),
          SizedBox(width: 8),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                _currentPath,
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileList() {
    if (_files.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Klasör boş'),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: _files.length,
      itemBuilder: (context, index) {
        FileSystemEntity entity = _files[index];
        bool isDirectory = entity is Directory;
        
        return ListTile(
          leading: _getFileIcon(entity),
          title: Text(
            entity.path.split('/').last,
            style: TextStyle(
              fontWeight: isDirectory ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          subtitle: isDirectory
              ? Text('Klasör')
              : Text(
                  '${FileManagerCore.formatFileSize(File(entity.path).lengthSync())} • ${FileManagerCore.getFileType(entity.path)}',
                ),
          trailing: isDirectory ? null : _buildFileActions(entity),
          onTap: () {
            if (isDirectory) {
              _loadFiles(entity.path);
            } else {
              _handleFileTap(entity);
            }
          },
          onLongPress: () => _showFileOptions(entity),
        );
      },
    );
  }

  Widget _getFileIcon(FileSystemEntity entity) {
    if (entity is Directory) {
      return Icon(Icons.folder, color: Colors.amber);
    }
    
    String fileType = FileManagerCore.getFileType(entity.path);
    Map<String, IconData> typeIcons = {
      'audio': Icons.audiotrack,
      'video': Icons.videocam,
      'image': Icons.image,
      'document': Icons.description,
      'apk': Icons.android,
    };
    
    return Icon(
      typeIcons[fileType] ?? Icons.insert_drive_file,
      color: _getFileColor(fileType),
    );
  }

  Color _getFileColor(String fileType) {
    Map<String, Color> colors = {
      'audio': Colors.green,
      'video': Colors.red,
      'image': Colors.purple,
      'document': Colors.blue,
      'apk': Colors.green,
      'unknown': Colors.grey,
    };
    
    return colors[fileType] ?? Colors.grey;
  }

  Widget _buildFileActions(FileSystemEntity entity) {
    return PopupMenuButton<String>(
      itemBuilder: (context) => [
        PopupMenuItem(value: 'open', child: Text('Aç')),
        PopupMenuItem(value: 'share', child: Text('Paylaş')),
        PopupMenuItem(value: 'rename', child: Text('Yeniden Adlandır')),
        PopupMenuItem(value: 'delete', child: Text('Sil', style: TextStyle(color: Colors.red))),
      ],
      onSelected: (value) => _handleFileAction(value, entity),
    );
  }

  void _handleFileTap(FileSystemEntity entity) {
    String fileType = FileManagerCore.getFileType(entity.path);
    
    switch (fileType) {
      case 'audio':
      case 'video':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MediaPlayerScreen(
              mediaPath: entity.path,
              isVideo: fileType == 'video',
            ),
          ),
        );
        break;
      case 'apk':
        FileManagerCore.installApk(entity.path);
        break;
      default:
        _showFileInfo(entity);
    }
  }

  void _handleFileAction(String action, FileSystemEntity entity) {
    switch (action) {
      case 'open':
        _handleFileTap(entity);
        break;
      case 'share':
        // Dosya paylaşımı
        break;
      case 'rename':
        _showRenameDialog(entity);
        break;
      case 'delete':
        _showDeleteDialog(entity);
        break;
    }
  }

  void _showSortOptions() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Sırala'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('Ada göre'),
              onTap: () {
                Navigator.pop(context);
                _sortFiles('name');
              },
            ),
            ListTile(
              title: Text('Türe göre'),
              onTap: () {
                Navigator.pop(context);
                _sortFiles('type');
              },
            ),
            ListTile(
              title: Text('Boyuta göre'),
              onTap: () {
                Navigator.pop(context);
                _sortFiles('size');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _sortFiles(String criteria) {
    setState(() {
      _files.sort((a, b) {
        if (a is Directory && b is! Directory) return -1;
        if (a is! Directory && b is Directory) return 1;
        
        switch (criteria) {
          case 'name':
            return a.path.compareTo(b.path);
          case 'type':
            return FileManagerCore.getFileType(a.path)
                .compareTo(FileManagerCore.getFileType(b.path));
          case 'size':
            if (a is File && b is File) {
              return a.lengthSync().compareTo(b.lengthSync());
            }
            return 0;
          default:
            return 0;
        }
      });
    });
  }

  void _showNewFolderDialog() {
    // Yeni klasör oluşturma dialogu
  }

  void _showFileOptions(FileSystemEntity entity) {
    // Dosya seçenekleri
  }

  void _showFileInfo(FileSystemEntity entity) {
    // Dosya bilgileri
  }

  void _showRenameDialog(FileSystemEntity entity) {
    // Yeniden adlandırma dialogu
  }

  void _showDeleteDialog(FileSystemEntity entity) {
    // Silme onay dialogu
  }
}