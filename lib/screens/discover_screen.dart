import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/supabase_service.dart';
import '../theme/app_theme.dart';
import '../widgets/movie_poster_item.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _allMovies = [];
  List<Movie> _filtered = [];
  bool _loading = true;
  String _selectedGenre = 'Todos';

  List<String> get _genres {
    final genres = _allMovies.map((m) => m.genre).toSet().toList()..sort();
    return ['Todos', ...genres];
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearch);
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    try {
      final movies = await SupabaseService.getMovies();
      setState(() {
        _allMovies = movies;
        _filtered = movies;
        _loading = false;
      });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  void _onSearch() => _applyFilter();

  void _applyFilter() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filtered = _allMovies.where((m) {
        final matchesQuery = query.isEmpty ||
            m.title.toLowerCase().contains(query) ||
            m.genre.toLowerCase().contains(query);
        final matchesGenre =
            _selectedGenre == 'Todos' || m.genre == _selectedGenre;
        return matchesQuery && matchesGenre;
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('DESCOBRIR')),
      body: Column(
        children: [
          // ── Campo de busca ─────────────────────────────────────────────
          Container(
            color: AppTheme.surface,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: TextField(
              controller: _searchController,
              style:
                  const TextStyle(color: AppTheme.textPrimary, fontSize: 13),
              decoration: const InputDecoration(
                hintText: 'Buscar filmes...',
                prefixIcon: Icon(Icons.search_rounded, size: 18),
              ),
            ),
          ),

          // ── Filtro de gênero ───────────────────────────────────────────
          if (!_loading && _allMovies.isNotEmpty)
            Container(
              height: 36,
              color: AppTheme.surfaceElevated,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: _genres.length,
                itemBuilder: (context, i) {
                  final genre = _genres[i];
                  final selected = genre == _selectedGenre;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedGenre = genre);
                      _applyFilter();
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: selected ? AppTheme.wine : Colors.transparent,
                        border: Border.all(
                          color: selected ? AppTheme.wine : AppTheme.border,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          genre,
                          style: TextStyle(
                            color: selected
                                ? Colors.white
                                : AppTheme.textSecondary,
                            fontSize: 10,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

          // ── Contador de resultados ─────────────────────────────────────
          if (!_loading)
            Container(
              width: double.infinity,
              color: AppTheme.background,
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              child: Text(
                '${_filtered.length} filme(s) encontrado(s)',
                style: const TextStyle(
                    color: AppTheme.textSecondary, fontSize: 11),
              ),
            ),

          // ── Grade de filmes ────────────────────────────────────────────
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                        color: AppTheme.wine, strokeWidth: 2))
                : _filtered.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.search_off_rounded,
                                color: AppTheme.textSecondary, size: 40),
                            SizedBox(height: 8),
                            Text(
                              'Nenhum filme encontrado',
                              style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 13),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.64,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: _filtered.length,
                        itemBuilder: (context, index) =>
                            MoviePosterItem(movie: _filtered[index]),
                      ),
          ),
        ],
      ),
    );
  }
}
