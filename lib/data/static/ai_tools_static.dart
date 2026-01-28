// lib/data/static/ai_tools_static.dart
class AiToolStatic {
  final String id;
  final String name;
  final String description;
  final String category;
  final String url;
  final bool isFree;
  final double rating;
  final String imagePath; // صور محلية - لا انتظار تحميل

  const AiToolStatic({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.url,
    required this.isFree,
    required this.rating,
    required this.imagePath,
  });
}

class StaticAiTools {
  // 50 أداة بالضبط - لا أكثر لا أقل
  static final List<AiToolStatic> allTools = [
    AiToolStatic(
      id: 'chatgpt',
      name: 'ChatGPT',
      description: 'المساعد الذكي الأشهر للمحادثة والكتابة',
      category: 'نص',
      url: 'https://chat.openai.com',
      isFree: true,
      rating: 4.9,
      imagePath: 'assets/tools/chatgpt.png',
    ),
    AiToolStatic(
      id: 'midjourney',
      name: 'Midjourney',
      description: 'إنشاء صور فنية بالذكاء الاصطناعي',
      category: 'صور',
      url: 'https://midjourney.com',
      isFree: false,
      rating: 4.8,
      imagePath: 'assets/tools/midjourney.png',
    ),
    // ... 48 أداة أخرى
    // نكتفي بـ 5 الآن ونكمل لاحقاً
  ];

  // البحث السريع (في الذاكرة - لا انتظار)
  static List<AiToolStatic> search(String query) {
    if (query.isEmpty) return allTools;

    final lowerQuery = query.toLowerCase();
    return allTools
        .where(
          (tool) =>
              tool.name.toLowerCase().contains(lowerQuery) ||
              tool.description.toLowerCase().contains(lowerQuery) ||
              tool.category.toLowerCase().contains(lowerQuery),
        )
        .toList();
  }

  // التصنيف السريع
  static List<AiToolStatic> byCategory(String category) {
    if (category == 'الكل') return allTools;
    return allTools.where((tool) => tool.category == category).toList();
  }
}
