import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import '../theme/app_theme.dart';
import 'main_navigation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLogin = true;
  bool _loading = false;
  String? _errorMsg;

  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _loading = true;
      _errorMsg = null;
    });

    try {
      if (_isLogin) {
        await SupabaseService.signIn(
          email: _emailCtrl.text,
          password: _passCtrl.text,
        );
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const MainNavigation()),
          );
        }
      } else {
        final res = await SupabaseService.signUp(
          email: _emailCtrl.text,
          password: _passCtrl.text,
          name: _nameCtrl.text,
        );
        if (mounted) {
          if (res.session != null) {
            // confirmação desativada → entra direto
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const MainNavigation()),
            );
          } else {
            setState(() {
              _isLogin = true;
              _errorMsg =
                  'Verifique seu e-mail para confirmar o cadastro, depois faça login.';
            });
          }
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _errorMsg = _translateError(e.toString()));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _translateError(String msg) {
    if (msg.contains('Invalid login credentials')) {
      return 'E-mail ou senha incorretos.';
    }
    if (msg.contains('Email not confirmed')) {
      return 'Confirme seu e-mail antes de entrar.';
    }
    if (msg.contains('User already registered')) {
      return 'Este e-mail já está cadastrado.';
    }
    if (msg.contains('Password should be at least')) {
      return 'A senha deve ter pelo menos 6 caracteres.';
    }
    return 'Ocorreu um erro. Tente novamente.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Cabeçalho do site ────────────────────────────────────────
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 380),
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.border, width: 1),
                ),
                child: Column(
                  children: [
                    // Banner vinho
                    Container(
                      width: double.infinity,
                      color: AppTheme.wine,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: const Column(
                        children: [
                          Text(
                            'CINELOG',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 6,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'seu diário de cinema',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFFE8C0C0),
                              fontSize: 11,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Formulário
                    Container(
                      color: AppTheme.surface,
                      padding: const EdgeInsets.all(20),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Título da seção
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.only(bottom: 10),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                      color: AppTheme.border, width: 1),
                                ),
                              ),
                              child: Text(
                                _isLogin ? 'Entrar na conta' : 'Criar conta',
                                style: const TextStyle(
                                  color: AppTheme.wine,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Nome (só no cadastro)
                            if (!_isLogin) ...[
                              _buildLabel('Nome completo'),
                              const SizedBox(height: 4),
                              TextFormField(
                                controller: _nameCtrl,
                                style: const TextStyle(
                                    color: AppTheme.textPrimary, fontSize: 13),
                                decoration: const InputDecoration(
                                  hintText: 'Seu nome',
                                ),
                                validator: (v) => (v == null || v.trim().isEmpty)
                                    ? 'Informe seu nome'
                                    : null,
                              ),
                              const SizedBox(height: 12),
                            ],

                            // E-mail
                            _buildLabel('E-mail'),
                            const SizedBox(height: 4),
                            TextFormField(
                              controller: _emailCtrl,
                              keyboardType: TextInputType.emailAddress,
                              style: const TextStyle(
                                  color: AppTheme.textPrimary, fontSize: 13),
                              decoration: const InputDecoration(
                                hintText: 'seuemail@exemplo.com',
                              ),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Informe o e-mail';
                                }
                                if (!v.contains('@')) {
                                  return 'E-mail inválido';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),

                            // Senha
                            _buildLabel('Senha'),
                            const SizedBox(height: 4),
                            TextFormField(
                              controller: _passCtrl,
                              obscureText: true,
                              style: const TextStyle(
                                  color: AppTheme.textPrimary, fontSize: 13),
                              decoration: const InputDecoration(
                                hintText: '••••••••',
                              ),
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return 'Informe a senha';
                                }
                                if (v.length < 6) {
                                  return 'Mínimo 6 caracteres';
                                }
                                return null;
                              },
                            ),

                            // Mensagem de erro
                            if (_errorMsg != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppTheme.wineDark,
                                  border: Border.all(
                                      color: AppTheme.wine, width: 1),
                                ),
                                child: Text(
                                  _errorMsg!,
                                  style: const TextStyle(
                                    color: Color(0xFFFFD0D0),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],

                            const SizedBox(height: 20),

                            // Botão principal
                            SizedBox(
                              width: double.infinity,
                              height: 40,
                              child: ElevatedButton(
                                onPressed: _loading ? null : _submit,
                                child: _loading
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Text(
                                        _isLogin
                                            ? 'ENTRAR'
                                            : 'CRIAR CONTA',
                                        style: const TextStyle(
                                          letterSpacing: 2,
                                          fontSize: 12,
                                        ),
                                      ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Alternar login/cadastro
                            const Divider(color: AppTheme.border),
                            const SizedBox(height: 8),
                            Center(
                              child: GestureDetector(
                                onTap: () => setState(() {
                                  _isLogin = !_isLogin;
                                  _errorMsg = null;
                                }),
                                child: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(fontSize: 12),
                                    children: [
                                      TextSpan(
                                        text: _isLogin
                                            ? 'Não tem conta? '
                                            : 'Já tem conta? ',
                                        style: const TextStyle(
                                            color: AppTheme.textSecondary),
                                      ),
                                      TextSpan(
                                        text: _isLogin
                                            ? 'Cadastre-se'
                                            : 'Faça login',
                                        style: const TextStyle(
                                          color: AppTheme.wineLight,
                                          decoration: TextDecoration.underline,
                                          decorationColor: AppTheme.wineLight,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppTheme.textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }
}
