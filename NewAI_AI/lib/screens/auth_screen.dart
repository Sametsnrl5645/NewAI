// lib/screens/auth_screen.dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:email_validator/email_validator.dart';
import 'package:provider/provider.dart';
import 'app_manager.dart';
import 'login_background_painter.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  
  bool _isLogin = true;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  
  // Tema renkleri
  final List<Color> _themeColors = [
    const Color(0xFFC367D4), // Neon mor
    const Color(0xFF00FF88), // Neon yeşil
    const Color(0xFFFF0080), // Neon pembe
    const Color(0xFF00BFFF), // Neon mavi
  ];
  int _selectedColorIndex = 0;

  // Form anahtarları
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Geçerli tema rengi
  Color get _currentColor => _themeColors[_selectedColorIndex];

  void _submitAuthForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Yükleme animasyonu
    await Future.delayed(const Duration(seconds: 2));

    final appManager = Provider.of<AppManager>(context, listen: false);
    
    if (_isLogin) {
      // Giriş işlemi - Provider ile
      bool success = await appManager.login(_emailController.text, _passwordController.text);
      if (success) {
        _showSuccessAnimation('Giriş Başarılı!');
        await Future.delayed(const Duration(seconds: 2));
        Navigator.of(context).pushReplacementNamed('/chat');
      } else {
        _showErrorDialog('Giriş başarısız! Bilgileri kontrol edin.');
        setState(() => _isLoading = false);
      }
    } else {
      // Kayıt işlemi
      if (_passwordController.text != _confirmPasswordController.text) {
        _showErrorDialog('Şifreler uyuşmuyor!');
        setState(() => _isLoading = false);
        return;
      }
      
      bool success = await appManager.register(_emailController.text, _passwordController.text);
      if (success) {
        _showSuccessAnimation('Kayıt Başarılı!');
        await Future.delayed(const Duration(seconds: 2));
        Navigator.of(context).pushReplacementNamed('/chat');
      } else {
        _showErrorDialog('Kayıt başarısız! Lütfen tekrar deneyin.');
        setState(() => _isLoading = false);
      }
    }
  }

  // Başarı animasyonu
  void _showSuccessAnimation(String message) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              'assets/success_auth.json',
              width: 150,
              height: 150,
            ),
            Text(
              message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Hata dialogu
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('Hata', style: TextStyle(color: Colors.white)),
        content: Text(message, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tamam', style: TextStyle(color: _currentColor)),
          ),
        ],
      ),
    );
  }

  // Email validasyonu
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'E-posta adresi gerekli';
    }
    if (!EmailValidator.validate(value)) {
      return 'Geçerli bir e-posta adresi girin';
    }
    return null;
  }

  // Şifre validasyonu
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Şifre gerekli';
    }
    if (value.length < 6) {
      return 'Şifre en az 6 karakter olmalı';
    }
    return null;
  }

  // Şifre tekrar validasyonu
  String? _validateConfirmPassword(String? value) {
    if (!_isLogin && value != _passwordController.text) {
      return 'Şifreler uyuşmuyor';
    }
    return null;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // NEON ARKA PLAN - login_screen'den
          CustomPaint(
            painter: NeonBackgroundPainter(),
            child: const SizedBox.expand(),
          ),
          
          // AUTH CONTENT - auth_screen'den
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/circuit_board_bg.png'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Animasyonlu Logo - auth_screen'den
                      _buildAnimatedLogo(),
                      const SizedBox(height: 20),
                      
                      // Dinamik Başlık - auth_screen'den
                      _buildAuthTitle(),
                      const SizedBox(height: 30),

                      // Tema Renk Seçici - auth_screen'den
                      _buildColorSelector(),
                      const SizedBox(height: 20),

                      // E-posta Alanı - auth_screen'den (geliştirilmiş)
                      _buildEmailField(),
                      const SizedBox(height: 15),

                      // Şifre Alanı - auth_screen'den (geliştirilmiş)
                      _buildPasswordField(),
                      const SizedBox(height: 15),

                      // Şifre Tekrar Alanı - auth_screen'den
                      if (!_isLogin) _buildConfirmPasswordField(),
                      if (!_isLogin) const SizedBox(height: 15),

                      // Giriş/Kayıt Butonu - birleştirilmiş
                      _buildAuthButton(),
                      const SizedBox(height: 20),

                      // Mod Değiştirme - auth_screen'den
                      _buildToggleAuthMode(),

                      // Şifremi Unuttum - auth_screen'den
                      if (_isLogin) _buildForgotPassword(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Animasyonlu Logo - auth_screen'den
  Widget _buildAnimatedLogo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_currentColor, _currentColor.withOpacity(0.3)],
        ),
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        radius: 50,
        backgroundColor: const Color(0xFF0D0D1A),
        child: Image.asset(
          'assets/newai_logo_circle.png',
          height: 60,
        ),
      ),
    );
  }

  // Dinamik Başlık - auth_screen'den
  Widget _buildAuthTitle() {
    return Column(
      children: [
        Text(
          _isLogin ? 'NewAI\'ye Hoş Geldin' : 'Yeni Hesap Oluştur',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: _currentColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _isLogin ? 'Devam etmek için giriş yap' : 'Haydi başlayalım!',
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  // Tema Renk Seçici - auth_screen'den
  Widget _buildColorSelector() {
    return Column(
      children: [
        const Text(
          '🎨 Tema Rengini Seç',
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: _themeColors.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => setState(() => _selectedColorIndex = index),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: _themeColors[index],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: index == _selectedColorIndex ? Colors.white : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // E-posta Alanı - auth_screen'den (geliştirilmiş)
  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      style: const TextStyle(color: Colors.white),
      validator: _validateEmail,
      decoration: InputDecoration(
        labelText: 'E-posta',
        labelStyle: TextStyle(color: _currentColor),
        prefixIcon: Icon(Icons.email_outlined, color: _currentColor),
        fillColor: const Color(0xFF2A2A47).withOpacity(0.7),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: _currentColor, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: _currentColor, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Colors.red, width: 1.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Colors.red, width: 2.0),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
      ),
    );
  }

  // Şifre Alanı - auth_screen'den (geliştirilmiş)
  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      style: const TextStyle(color: Colors.white),
      validator: _validatePassword,
      decoration: InputDecoration(
        labelText: 'Şifre',
        labelStyle: TextStyle(color: _currentColor),
        prefixIcon: Icon(Icons.lock_outline, color: _currentColor),
        suffixIcon: IconButton(
          icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off, color: _currentColor),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
        fillColor: const Color(0xFF2A2A47).withOpacity(0.7),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: _currentColor, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: _currentColor, width: 2.0),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
      ),
    );
  }

  // Şifre Tekrar Alanı - auth_screen'den
  Widget _buildConfirmPasswordField() {
    return TextFormField(
      controller: _confirmPasswordController,
      obscureText: _obscureConfirmPassword,
      style: const TextStyle(color: Colors.white),
      validator: _validateConfirmPassword,
      decoration: InputDecoration(
        labelText: 'Şifreyi Tekrar Gir',
        labelStyle: TextStyle(color: _currentColor),
        prefixIcon: Icon(Icons.lock_reset, color: _currentColor),
        suffixIcon: IconButton(
          icon: Icon(_obscureConfirmPassword ? Icons.visibility : Icons.visibility_off, color: _currentColor),
          onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
        ),
        fillColor: const Color(0xFF2A2A47).withOpacity(0.7),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: _currentColor, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: _currentColor, width: 2.0),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
      ),
    );
  }

  // Giriş/Kayıt Butonu - birleştirilmiş
  Widget _buildAuthButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _submitAuthForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: _currentColor,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          elevation: 5,
          shadowColor: _currentColor.withOpacity(0.5),
        ),
        child: _isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(Colors.white),
                ),
              )
            : Text(
                _isLogin ? 'Giriş Yap' : 'Kayıt Ol',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  // Mod Değiştirme - auth_screen'den
  Widget _buildToggleAuthMode() {
    return TextButton(
      onPressed: _isLoading
          ? null
          : () {
              setState(() {
                _isLogin = !_isLogin;
                _emailController.clear();
                _passwordController.clear();
                _confirmPasswordController.clear();
              });
            },
      child: Text(
        _isLogin ? 'Hesabın yok mu? Kayıt Ol' : 'Zaten hesabın var mı? Giriş Yap',
        style: TextStyle(
          color: _currentColor,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Şifremi Unuttum - auth_screen'den
  Widget _buildForgotPassword() {
    return TextButton(
      onPressed: _isLoading ? null : _handleForgotPassword,
      child: Text(
        'Şifremi Unuttum?',
        style: TextStyle(
          color: _currentColor.withOpacity(0.8),
          fontSize: 14,
        ),
      ),
    );
  }

  void _handleForgotPassword() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A47),
        title: const Text('Şifremi Unuttum', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Şifre sıfırlama linki e-posta adresinize gönderilecek.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessAnimation('Şifre sıfırlama linki gönderildi!');
            },
            child: Text('Gönder', style: TextStyle(color: _currentColor)),
          ),
        ],
      ),
    );
  }
}