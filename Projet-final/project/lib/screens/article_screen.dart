import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/storage_service.dart';
import '../widgets/app_colors.dart';
class ArticleScreen extends StatelessWidget {
  final Article article;
  final StorageService storage;

  const ArticleScreen({
    super.key,
    required this.article,
    required this.storage,
  });
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListenableBuilder(
      listenable: storage,
      builder: (context, _) {
        final currentArticle = storage.articles.firstWhere(
          (a) => a.id == article.id,
          orElse: () => article,
        );

        return Scaffold(
          backgroundColor: isDark ? AppColors.backgroundDark : Colors.white,
          body: Column(
            children: [Container(
                width: double.infinity,
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 12,
                  left: 16,
                  right: 16,
                  bottom: 32,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.primary.withValues(alpha: 0.25)
                      : AppColors.primaryLight,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(28),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _circleButton(
                          context,
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                        _circleButton(
                          context,
                          icon: currentArticle.isLiked
                              ? Icons.favorite
                              : Icons.favorite_border,
                          iconColor: currentArticle.isLiked ? Colors.red : null,
                          onTap: () => storage.toggleArticleLike(currentArticle.id),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      currentArticle.iconEmoji,
                      style: const TextStyle(fontSize: 64),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Text(
                      currentArticle.category.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currentArticle.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${currentArticle.readTimeMinutes} min de lecture · Mis à jour aujourd\'hui',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ...currentArticle.paragraphs.map(
                      (p) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          p,
                          style: const TextStyle(fontSize: 15, height: 1.6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: currentArticle.isLiked
                          ? AppColors.primaryLight
                          : AppColors.primary,
                      foregroundColor: currentArticle.isLiked
                          ? AppColors.primary
                          : Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => storage.toggleArticleLike(currentArticle.id),
                    child: Text(
                      currentArticle.isLiked
                          ? 'Article aimé ✓'
                          : 'J\'ai aimé cet article',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _circleButton(
    BuildContext context, {
    required IconData icon,
    Color? iconColor,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: iconColor),
      ),
    );
  }
}