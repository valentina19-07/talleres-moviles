import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../services/storage_service.dart';
import 'login_screen.dart';

class EvidenceScreen extends StatefulWidget {
  const EvidenceScreen({super.key});
  @override
  State<EvidenceScreen> createState() => _EvidenceScreenState();
}

class _EvidenceScreenState extends State<EvidenceScreen> {
  Map<String, String?> _userInfo = {};
  String? _token;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final info = await StorageService.getUserInfo();
    final token = await StorageService.getToken();
    setState(() {
      _userInfo = info;
      _token = token;
      _loading = false;
    });
  }

  Future<void> _logout() async {
    await context.read<AuthProvider>().logout();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Evidencia de Almacenamiento'),
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header perfil
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6C63FF), Color(0xFF9C8FFF)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 36,
                          backgroundColor: Colors.white24,
                          child: Icon(Icons.person, size: 40, color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _userInfo['name'] ?? 'Sin nombre',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          _userInfo['email'] ?? 'Sin email',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // SharedPreferences
                  _sectionTitle('📦 SharedPreferences (no sensible)'),
                  _infoCard([
                    _infoRow(Icons.badge, 'Nombre', _userInfo['name'] ?? '—'),
                    _infoRow(Icons.email, 'Email', _userInfo['email'] ?? '—'),
                  ]),
                  const SizedBox(height: 20),

                  // SecureStorage
                  _sectionTitle('🔐 FlutterSecureStorage (sensible)'),
                  _infoCard([
                    _infoRow(
                      _token != null ? Icons.verified_user : Icons.no_encryption,
                      'Estado de sesión',
                      _token != null ? '✅ Token presente' : '❌ Sin token',
                      valueColor: _token != null ? Colors.green : Colors.red,
                    ),
                    if (_token != null)
                      _infoRow(
                        Icons.key,
                        'Access Token',
                        '${_token!.substring(0, 20)}...',
                        isMonospace: true,
                      ),
                  ]),
                  const SizedBox(height: 32),

                  // Botón logout
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: _logout,
                      icon: const Icon(Icons.logout, color: Colors.red),
                      label: const Text('Cerrar sesión',
                          style: TextStyle(color: Colors.red, fontSize: 16)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      );

  Widget _infoCard(List<Widget> children) => Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(children: children),
        ),
      );

  Widget _infoRow(IconData icon, String label, String value,
          {Color? valueColor, bool isMonospace = false}) =>
      ListTile(
        leading: Icon(icon, color: const Color(0xFF6C63FF)),
        title: Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
            fontFamily: isMonospace ? 'monospace' : null,
          ),
        ),
      );
}