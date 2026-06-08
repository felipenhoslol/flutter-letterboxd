import 'package:flutter/material.dart';
import '../models/review.dart';
import '../theme/app_theme.dart';

class ReviewCard extends StatefulWidget {
  final Review review;

  const ReviewCard({super.key, required this.review});

  @override
  State<ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends State<ReviewCard> {
  void _toggleLike() {
    setState(() {
      if (widget.review.isLiked) {
        widget.review.isLiked = false;
        widget.review.likes--;
      } else {
        widget.review.isLiked = true;
        widget.review.likes++;
      }
    });
  }

  Widget _buildStars(double rating) {
    final fullStars = rating.floor();
    final hasHalf = (rating - fullStars) >= 0.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < fullStars) {
          return const Icon(Icons.star_rounded,
              color: AppTheme.starColor, size: 13);
        } else if (i == fullStars && hasHalf) {
          return const Icon(Icons.star_half_rounded,
              color: AppTheme.starColor, size: 13);
        }
        return const Icon(Icons.star_outline_rounded,
            color: AppTheme.starColor, size: 13);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Cabeçalho: faixa vinho ─────────────────────────────────────
          Container(
            color: AppTheme.wineDark,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 13,
                  backgroundColor: AppTheme.surfaceElevated,
                  child: ClipOval(
                    child: Image.network(
                      widget.review.userAvatarUrl,
                      width: 26,
                      height: 26,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Text(
                            widget.review.userName.isNotEmpty
                                ? widget.review.userName[0].toUpperCase()
                                : 'U',
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.review.userName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
                _buildStars(widget.review.rating),
              ],
            ),
          ),

          // ── Corpo: pôster + comentário ─────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.border, width: 1),
                  ),
                  child: Image.network(
                    widget.review.movie.posterUrl,
                    width: 58,
                    height: 84,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 58,
                      height: 84,
                      color: AppTheme.surfaceElevated,
                      child: const Icon(Icons.movie,
                          color: AppTheme.textSecondary, size: 18),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.review.movie.title,
                        style: const TextStyle(
                          color: AppTheme.wineLight,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          decoration: TextDecoration.underline,
                          decorationColor: AppTheme.wineLight,
                        ),
                      ),
                      Text(
                        widget.review.movie.year,
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.review.comment,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Rodapé: ações ─────────────────────────────────────────────
          Container(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme.border)),
            ),
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: Row(
              children: [
                // Botão curtir
                GestureDetector(
                  onTap: _toggleLike,
                  child: Row(
                    children: [
                      Icon(
                        widget.review.isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: widget.review.isLiked
                            ? AppTheme.wine
                            : AppTheme.textSecondary,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.review.likes} curtidas',
                        style: TextStyle(
                          color: widget.review.isLiked
                              ? AppTheme.wine
                              : AppTheme.textSecondary,
                          fontSize: 11,
                          fontWeight: widget.review.isLiked
                              ? FontWeight.w700
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                const Row(
                  children: [
                    Icon(Icons.chat_bubble_outline_rounded,
                        color: AppTheme.textSecondary, size: 14),
                    SizedBox(width: 4),
                    Text(
                      'Comentar',
                      style: TextStyle(
                          color: AppTheme.textSecondary, fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
