import 'package:flutter/material.dart';
import '../repositories/user_repo.dart';
import '../services/state.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userC = TextEditingController(); final passC = TextEditingController();
  bool loading = false; String? error;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('Koperasi Merah Putih', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                TextField(controller: userC, decoration: const InputDecoration(labelText: 'Pengguna')),
                TextField(controller: passC, decoration: const InputDecoration(labelText: 'Kata Sandi'), obscureText: true),
                if (error != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(error!, style: const TextStyle(color: Colors.red))),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: loading ? null : () async {
                    setState(() { loading = true; error = null; });
                    final u = await UserRepo().authenticate(userC.text, passC.text);
                    setState(() { loading = false; });
                    if (u == null) { setState(() => error = 'Login gagal'); }
                    else {
                      if (!mounted) return;
                      context.read<AppState>().setUser(id: u.id!, role: u.role);
                      Navigator.pushReplacementNamed(context, '/');
                    }
                  }, child: Text(loading ? '...' : 'Masuk'),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
