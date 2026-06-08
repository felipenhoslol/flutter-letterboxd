import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/review.dart';
import '../services/supabase_service.dart';
import '../theme/app_theme.dart';
import '../widgets/review_card.dart';
import '../widgets/weekly_highlight_item.dart';

// Avaliações fixas (feed da comunidade) — dados locais
List<Review> _buildMockReviews(List<Movie> movies) {
  if (movies.isEmpty) return [];
  final avatars = [
    'https://i.pravatar.cc/150?img=3',
    'https://i.pravatar.cc/150?img=5',
    'https://i.pravatar.cc/150?img=12',
    'https://i.pravatar.cc/150?img=9',
    'https://i.pravatar.cc/150?img=15',
    'https://i.pravatar.cc/150?img=47',
  ];
  final users = [
    'cine_marcos',
    'julia_films',
    'pedro_cineasta',
    'ana_critica',
    'rafael_movie',
    'leticia_cine',
  ];
  final comments = [
    'Uma obra épica. A fotografia é de outro mundo e a direção impecável.',
    'Simplesmente um dos melhores filmes da década. Performance incrível.',
    'Bizarro no melhor sentido possível. Ousado e único.',
    'Me destruiu emocionalmente. Um filme sobre tempo, saudade e escolhas.',
    'Perturbador e necessário. O silêncio fala mais alto que qualquer som.',
    'Trilha sonora absurda e atuações que dominam cada cena.',
  ];
  final ratings = [4.5, 5.0, 4.0, 4.5, 5.0, 3.5];
  final likes = [142, 237, 89, 318, 201, 74];

  return List.generate(
    users.length,
    (i) => Review(
      id: 'mock_$i',
      userName: users[i],
      userAvatarUrl: avatars[i],
      movie: movies[i % movies.length],
      rating: ratings[i],
      comment: comments[i],
      likes: likes[i],
    ),
  );
}

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  List<Movie> _movies = [];
  List<Review> _reviews = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    try {
      final movies = await SupabaseService.getMovies();
      setState(() {
        _movies = movies;
        _reviews = _buildMockReviews(movies);
        _loading = false;
      });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('CINELOG'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined, size: 22),
            onPressed: () {},
            tooltip: 'Adicionar avaliação',
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, size: 22),
            onPressed: () {},
            tooltip: 'Notificações',
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(
                  color: AppTheme.wine, strokeWidth: 2))
          : RefreshIndicator(
              color: AppTheme.wine,
              backgroundColor: AppTheme.surface,
              onRefresh: _loadMovies,
              child: CustomScrollView(
                slivers: [
                  // ── Destaques da semana ────────────────────────────────
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeader('EM DESTAQUE ESTA SEMANA'),
                        if (_movies.isEmpty)
                          const Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              'Nenhum filme encontrado. Execute o SQL no Supabase.',
                              style: TextStyle(
                                  color: AppTheme.textSecondary, fontSize: 12),
                            ),
                          )
                        else
                          SizedBox(
                            height: 195,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding:
                                  const EdgeInsets.fromLTRB(12, 10, 12, 10),
                              itemCount: _movies.take(8).length,
                              itemBuilder: (context, index) =>
                                  WeeklyHighlightItem(
                                      movie: _movies[index]),
                            ),
                          ),
                        _buildSectionHeader('AVALIAÇÕES DA COMUNIDADE'),
                      ],
                    ),
                  ),

                  // ── Feed de avaliações ─────────────────────────────────
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) =>
                          ReviewCard(review: _reviews[index]),
                      childCount: _reviews.length,
                    ),
                  ),

                  const SliverToBoxAdapter(
                      child: SizedBox(height: 24)),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          top: BorderSide(color: AppTheme.border),
          bottom: BorderSide(color: AppTheme.border),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 12,
            color: AppTheme.wine,
            margin: const EdgeInsets.only(right: 8),
          ),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.wine,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
