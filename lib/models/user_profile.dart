import 'movie.dart';

class UserProfile {
  final String name;
  final String username;
  final String avatarUrl;
  final String bio;
  final int moviesWatched;
  final int followers;
  final int following;
  final List<Movie> ratedMovies;

  const UserProfile({
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.bio,
    required this.moviesWatched,
    required this.followers,
    required this.following,
    required this.ratedMovies,
  });
}
