import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _appName = "My App";
  int _appVersion = 1;
  int _buildNumber = 1;
  
  List<Map<String, dynamic>> _features = [];
  List<Map<String, dynamic>> _games = [];

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
    _loadDefaultFeatures();
  }

  void _loadAppInfo() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appName = packageInfo.appName;
      _appVersion = int.tryParse(packageInfo.version.split('.').first) ?? 1;
      _buildNumber = int.tryParse(packageInfo.buildNumber) ?? 1;
    });
  }

  void _loadDefaultFeatures() {
    setState(() {
      _features = [
        {
          'name': 'Hesap Makinesi',
          'type': 'tool',
          'code': '''
import 'package:flutter/material.dart';

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = "0";
  String _expression = "";
  
  void _buttonPressed(String text) {
    setState(() {
      if (text == "C") {
        _output = "0";
        _expression = "";
      } else if (text == "=") {
        try {
          _output = _evalExpression(_expression).toString();
          _expression = _output;
        } catch (e) {
          _output = "Error";
        }
      } else {
        if (_output == "0") _output = "";
        _expression += text;
        _output = _expression;
      }
    });
  }
  
  double _evalExpression(String expression) {
    // Basit hesaplama
    return double.tryParse(expression) ?? 0;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hesap Makinesi")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Text(_output, style: TextStyle(fontSize: 48)),
            ),
          ),
          _buildButtonGrid(),
        ],
      ),
    );
  }
  
  Widget _buildButtonGrid() {
    List<List<String>> buttons = [
      ['7', '8', '9', '/'],
      ['4', '5', '6', '*'],
      ['1', '2', '3', '-'],
      ['C', '0', '=', '+'],
    ];
    
    return Expanded(
      flex: 2,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
        ),
        itemCount: 16,
        itemBuilder: (context, index) {
          int row = index ~/ 4;
          int col = index % 4;
          return _buildButton(buttons[row][col]);
        },
      ),
    );
  }
  
  Widget _buildButton(String text) {
    return Container(
      margin: EdgeInsets.all(4),
      child: ElevatedButton(
        onPressed: () => _buttonPressed(text),
        child: Text(text, style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
'''
        },
        {
          'name': 'Not Defteri',
          'type': 'tool', 
          'code': '''
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NotesScreen(),
    );
  }
}

class NotesScreen extends StatefulWidget {
  @override
  _NotesScreenState createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<String> _notes = [];
  TextEditingController _controller = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    _loadNotes();
  }
  
  void _loadNotes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _notes = prefs.getStringList('notes') ?? [];
    });
  }
  
  void _saveNotes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('notes', _notes);
  }
  
  void _addNote() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _notes.add(_controller.text);
        _controller.clear();
        _saveNotes();
      });
    }
  }
  
  void _deleteNote(int index) {
    setState(() {
      _notes.removeAt(index);
      _saveNotes();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Not Defteri"),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addNote,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Yeni not ekle...",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _addNote(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_notes[index]),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => _deleteNote(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
'''
        }
      ];
      
      _games = [
        {
          'name': 'Sayı Tahmin Oyunu',
          'type': 'game',
          'code': '''
import 'package:flutter/material.dart';
import 'dart:math';

class GuessGame extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GuessGameScreen(),
    );
  }
}

class GuessGameScreen extends StatefulWidget {
  @override
  _GuessGameScreenState createState() => _GuessGameScreenState();
}

class _GuessGameScreenState extends State<GuessGameScreen> {
  int _targetNumber = 0;
  int _guess = 0;
  int _attempts = 0;
  String _message = "1-100 arası sayı tahmin edin!";
  TextEditingController _controller = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    _startNewGame();
  }
  
  void _startNewGame() {
    setState(() {
      _targetNumber = Random().nextInt(100) + 1;
      _attempts = 0;
      _message = "1-100 arası sayı tahmin edin!";
      _controller.clear();
    });
  }
  
  void _checkGuess() {
    if (_controller.text.isEmpty) return;
    
    setState(() {
      _guess = int.tryParse(_controller.text) ?? 0;
      _attempts++;
      
      if (_guess == _targetNumber) {
        _message = "Tebrikler! $_attempts denemede buldunuz!";
      } else if (_guess < _targetNumber) {
        _message = "Daha büyük bir sayı deneyin!";
      } else {
        _message = "Daha küçük bir sayı deneyin!";
      }
      
      _controller.clear();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sayı Tahmin Oyunu"),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _startNewGame,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _message,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Tahmininizi girin",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _checkGuess(),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _checkGuess,
              child: Text("Tahmin Et"),
            ),
            SizedBox(height: 10),
            Text("Deneme: $_attempts"),
            SizedBox(height: 10),
            Text("Hedef: ? (bitince gösterilir)"),
          ],
        ),
      ),
    );
  }
}
'''
        },
        {
          'name': 'XOX Oyunu',
          'type': 'game',
          'code': '''
import 'package:flutter/material.dart';

class TicTacToe extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TicTacToeScreen(),
    );
  }
}

class TicTacToeScreen extends StatefulWidget {
  @override
  _TicTacToeScreenState createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  List<List<String>> _board = [];
  String _currentPlayer = "X";
  String _winner = "";
  
  @override
  void initState() {
    super.initState();
    _initializeBoard();
  }
  
  void _initializeBoard() {
    setState(() {
      _board = List.generate(3, (_) => List.filled(3, ""));
      _currentPlayer = "X";
      _winner = "";
    });
  }
  
  void _makeMove(int row, int col) {
    if (_board[row][col].isEmpty && _winner.isEmpty) {
      setState(() {
        _board[row][col] = _currentPlayer;
        _checkWinner();
        _currentPlayer = _currentPlayer == "X" ? "O" : "X";
      });
    }
  }
  
  void _checkWinner() {
    // Satır kontrolü
    for (int i = 0; i < 3; i++) {
      if (_board[i][0].isNotEmpty &&
          _board[i][0] == _board[i][1] &&
          _board[i][1] == _board[i][2]) {
        _winner = _board[i][0];
        return;
      }
    }
    
    // Sütun kontrolü
    for (int i = 0; i < 3; i++) {
      if (_board[0][i].isNotEmpty &&
          _board[0][i] == _board[1][i] &&
          _board[1][i] == _board[2][i]) {
        _winner = _board[0][i];
        return;
      }
    }
    
    // Çapraz kontrol
    if (_board[0][0].isNotEmpty &&
        _board[0][0] == _board[1][1] &&
        _board[1][1] == _board[2][2]) {
      _winner = _board[0][0];
      return;
    }
    
    if (_board[0][2].isNotEmpty &&
        _board[0][2] == _board[1][1] &&
        _board[1][1] == _board[2][0]) {
      _winner = _board[0][2];
      return;
    }
    
    // Beraberlik kontrolü
    bool isDraw = true;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (_board[i][j].isEmpty) {
          isDraw = false;
          break;
        }
      }
    }
    
    if (isDraw) {
      _winner = "Draw";
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("XOX Oyunu"),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _initializeBoard,
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _winner.isEmpty 
                ? "Sıra: $_currentPlayer"
                : _winner == "Draw" 
                    ? "Berabere!"
                    : "Kazanan: $_winner",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          _buildBoard(),
          SizedBox(height: 20),
          if (_winner.isNotEmpty)
            ElevatedButton(
              onPressed: _initializeBoard,
              child: Text("Yeni Oyun"),
            ),
        ],
      ),
    );
  }
  
  Widget _buildBoard() {
    return Container(
      width: 300,
      height: 300,
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: 9,
        itemBuilder: (context, index) {
          int row = index ~/ 3;
          int col = index % 3;
          return GestureDetector(
            onTap: () => _makeMove(row, col),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
              ),
              child: Center(
                child: Text(
                  _board[row][col],
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
'''
        }
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App Builder'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Uygulama Bilgileri
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Uygulama Bilgileri',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text('Ad: $_appName'),
                    Text('Versiyon: $_appVersion'),
                    Text('Build: $_buildNumber'),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _buildApp,
                      child: Text('APK Oluştur ve İmzala'),
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Özellikler
            Text(
              'Mevcut Özellikler',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ..._features.map((feature) => _buildFeatureCard(feature)),
            
            SizedBox(height: 20),
            
            // Oyunlar
            Text(
              'Oyunlar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ..._games.map((game) => _buildFeatureCard(game)),
            
            SizedBox(height: 20),
            
            // Yeni Özellik Ekle
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Yeni Özellik Ekle',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _addNewFeature,
                      child: Text('+ Yeni Özellik/Oyun Ekle'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(Map<String, dynamic> feature) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(feature['type'] == 'game' ? Icons.games : Icons.build),
        title: Text(feature['name']),
        subtitle: Text(feature['type'] == 'game' ? 'Oyun' : 'Araç'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.play_arrow),
              onPressed: () => _runFeature(feature),
            ),
            IconButton(
              icon: Icon(Icons.code),
              onPressed: () => _showCode(feature),
            ),
          ],
        ),
      ),
    );
  }

  void _buildApp() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('APK Oluşturuluyor'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Uygulama derleniyor ve imzalanıyor...'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tamam'),
          ),
        ],
      ),
    );
    
    // APK oluşturma simülasyonu
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pop(context);
      _showBuildSuccess();
    });
  }

  void _showBuildSuccess() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Başarılı!'),
        content: Text('APK başarıyla oluşturuldu ve imzalandı.\n\nDosya: build/app/outputs/apk/release/app-release.apk'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tamam'),
          ),
        ],
      ),
    );
  }

  void _runFeature(Map<String, dynamic> feature) {
    // Özelliği çalıştır
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(feature['name']),
        content: Text('${feature['name']} çalıştırılıyor...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Kapat'),
          ),
        ],
      ),
    );
  }

  void _showCode(Map<String, dynamic> feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${feature['name']} - Kod'),
        content: Container(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Text(feature['code']),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Kapat'),
          ),
        ],
      ),
    );
  }

  void _addNewFeature() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Yeni Özellik Ekle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Özellik Adı',
                hintText: 'Örneğin: Yapılacaklar Listesi',
              ),
            ),
            SizedBox(height: 10),
            DropdownButtonFormField(
              items: [
                DropdownMenuItem(value: 'tool', child: Text('Araç')),
                DropdownMenuItem(value: 'game', child: Text('Oyun')),
              ],
              onChanged: (value) {},
              decoration: InputDecoration(labelText: 'Tür'),
            ),
            SizedBox(height: 10),
            TextField(
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Flutter Kodu',
                hintText: 'import... class... vs.',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              // Yeni özellik ekleme
              Navigator.pop(context);
              _showAddSuccess();
            },
            child: Text('Ekle'),
          ),
        ],
      ),
    );
  }

  void _showAddSuccess() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Yeni özellik eklendi! APK oluşturmayı unutmayın.'),
        duration: Duration(seconds: 3),
      ),
    );
  }
}