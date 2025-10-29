#!/bin/bash

echo "🔧 NewAI Gizli Build Sistemi"
echo "============================"

# Gizli sürüm düzeltme
echo "🕵️  Sürümler kontrol ediliyor (gizli)..."
dart lib/core/hidden_version_fixer.dart

# Normal build işlemleri (sessiz)
echo "📦 Paketler yükleniyor..."
flutter pub get > /dev/null 2>&1

echo "🔨 Release APK oluşturuluyor..."
flutter build apk --release --no-pub

echo "✅ BAŞARILI! APK hazır."
echo "📱 build/app/outputs/apk/release/app-release.apk"