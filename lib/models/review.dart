import 'movie.dart';

class Review {
  final String id;
  final String userName;
  final String userAvatarUrl;
  final Movie movie;
  final double rating;
  final String comment;
  int likes;
  bool isLiked;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatarUrl,
    required this.movie,
    required this.rating,
    required this.comment,
    required this.likes,
    this.isLiked = false,
  });
}
