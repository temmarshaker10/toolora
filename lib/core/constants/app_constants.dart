// lib/core/constants/app_constants.dart
class WarConstants {
  // لا تلمس هذه الأرقام - محسوبة بدقة
  static const int initialToolCount = 50; // ليس 100، ليس 20، بل 50 بالضبط
  static const double cardAspectRatio = 0.8; // نسبة ذهبية
  static const int toolsPerRow = 3; // للموبايل: 2، للويب: 3

  // الألوان القاتلة
  static const int primaryColor = 0xFF1A237E; // أزرق عميق ثقة
  static const int accentColor = 0xFFFF6F00; // برتقالي طاقة

  // سرعة الحرب
  static const Duration pageTransition = Duration(milliseconds: 200);
  static const Duration shimmerDuration = Duration(milliseconds: 1000);

  // شعار المعركة
  static const String warCry = "Toolora - أدوات الذكاء الاصطناعي في ثوان";
}
