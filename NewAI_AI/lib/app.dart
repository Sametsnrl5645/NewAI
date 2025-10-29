import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/config/environment.dart';
import 'core/services/firebase_service.dart';
import 'core/router/app_router.dart';

class NewAIApp extends ConsumerStatefulWidget {
  const NewAIApp({Key? key}) : super(key: key);

  @override
  ConsumerState<NewAIApp> createState() => _NewAIAppState();
}

class _NewAIAppState extends ConsumerState<NewAIApp> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Load environment
    await Environment.load();
    
    // Initialize Firebase
    await FirebaseService.initialize();
    
    // Initialize other services
    _initializeServices();
  }

  void _initializeServices() {
    // Initialize AI Service
    final aiService = ref.read(aiServiceProvider);
    aiService.initialize();
    
    // Initialize Auth Service
    final authService = ref.read(authServiceProvider);
    authService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: Environment.appName,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      routerConfig: goRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}