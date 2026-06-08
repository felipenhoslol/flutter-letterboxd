import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../theme/app_theme.dart';

class WeeklyHighlightItem extends StatelessWidget {
  final Movie movie;

  const WeeklyHighlightItem({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.border, width: 1),
            ),
            child: Image.network(
              movie.posterUrl,
              width: 100,
              height: 148,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 100,
                height: 148,
                color: AppTheme.surfaceElevated,
                child: const Icon(Icons.movie,
                    color: AppTheme.textSecondary, size: 28),
              ),
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  width: 100,
                  height: 148,
                  color: AppTheme.surfaceElevated,
                  child: const Center(
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 1.5, color: AppTheme.wine),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 5),
          Text(
            movie.title,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            movie.year,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
