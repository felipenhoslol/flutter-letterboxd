import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/movie.dart';
import '../services/supabase_service.dart';
import '../theme/app_theme.dart';
import '../widgets/movie_poster_item.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<Movie> _movies = [];
  Map<String, dynamic>? _profile;
  bool _loading = true;

  User? get _user => SupabaseService.currentUser;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([
        SupabaseService.getMovies(),
        if (_user != null) SupabaseService.getUserProfile(_user!.id),
      ]);
      setState(() {
        _movies = results[0] as List<Movie>;
        if (_user != null && results.length > 1) {
          _profile = results[1] as Map<String, dynamic>?;
        }
        _loading = false;
      });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  Future<void> _signOut() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: const Text('Sair da conta',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 14)),
        content: const Text('Tem certeza que deseja sair?',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('SAIR'),
          ),
        ],
      ),
    );
    if (confirm == true && mounted) {
      await SupabaseService.signOut();
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (_) => false,
      );
    }
  }

  String get _displayName {
    if (_profile != null) {
      return _profile!['full_name'] as String? ??
          _profile!['username'] as String? ??
          _user?.email?.split('@').first ??
          'Usuário';
    }
    return _user?.email?.split('@').first ?? 'Usuário';
  }

  String get _displayUsername {
    if (_profile != null) {
      final u = _profile!['username'] as String?;
      if (u != null) return '@$u';
    }
    return '@${_user?.email?.split('@').first ?? 'user'}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('MEU PERFIL'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, size: 20),
            onPressed: _signOut,
            tooltip: 'Sair',
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(
                  color: AppTheme.wine, strokeWidth: 2))
          : RefreshIndicator(
              color: AppTheme.wine,
              backgroundColor: AppTheme.surface,
              onRefresh: _loadData,
              child: CustomScrollView(
                slivers: [
                  // ── Cabeçalho do perfil ──────────────────────────────
                  SliverToBoxAdapter(
                    child: _buildProfileHeader(),
                  ),

                  // ── Seção de filmes ──────────────────────────────────
                  SliverToBoxAdapter(
                    child: _buildSectionHeader(
                        'FILMES DISPONÍVEIS NO CATÁLOGO',
                        _movies.length),
                  ),

                  // ── Grade ────────────────────────────────────────────
                  SliverPadding(
                    padding: const EdgeInsets.all(12),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.64,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) =>
                            MoviePosterItem(movie: _movies[index]),
                        childCount: _movies.length,
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 32)),
                ],
              ),
            ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      color: AppTheme.surface,
      child: Column(
        children: [
          // ── Faixa vinho com avatar ───────────────────────────────────
          Container(
            color: AppTheme.wineDark,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: AppTheme.surface,
                    child: Text(
                      _displayName.isNotEmpty
                          ? _displayName[0].toUpperCase()
                          : 'U',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        _displayUsername,
                        style: const TextStyle(
                          color: Color(0xFFE8C0C0),
                          fontSize: 12,
                        ),
                      ),
                      if (_user?.email != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          _user!.email!,
                          style: const TextStyle(
                            color: Color(0xFFD0A0A0),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Stats ────────────────────────────────────────────────────
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppTheme.border),
              ),
            ),
            child: Row(
              children: [
                _buildStat('${_movies.length}', 'Filmes'),
                _buildStatDivider(),
                _buildStat('0', 'Avaliados'),
                _buildStatDivider(),
                _buildStat('0', 'Seguidores'),
              ],
            ),
          ),

          // ── Botão editar ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              height: 36,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit_outlined, size: 14),
                label: const Text('EDITAR PERFIL',
                    style: TextStyle(fontSize: 11, letterSpacing: 1)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.textPrimary,
                  side: const BorderSide(color: AppTheme.border),
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppTheme.wine,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                  color: AppTheme.textSecondary, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(width: 1, height: 36, color: AppTheme.border);
  }

  Widget _buildSectionHeader(String title, int count) {
    return Container(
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
              width: 3, height: 12, color: AppTheme.wine,
              margin: const EdgeInsets.only(right: 8)),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.wine,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          const Spacer(),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            color: AppTheme.wine,
            child: Text(
              '$count',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
