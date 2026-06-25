import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import 'login.dart';

class ProfilePage extends StatefulWidget {
  final Map usuario;

  const ProfilePage({super.key, required this.usuario});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Map user;

  @override
  void initState() {
    super.initState();
    user = Map.from(widget.usuario);
  }

  Future<void> editUserDialog() async {
    final nameCtrl = TextEditingController(text: user['username']);

    final emailCtrl = TextEditingController(text: user['email']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        title: const Text(
          "Editar Perfil",
          style: TextStyle(
            color: Color(0xFF081A78),
            fontWeight: FontWeight.bold,
          ),
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                labelText: "Nombre",
                prefixIcon: const Icon(Icons.person, color: Color(0xFF081A78)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(
                labelText: "Correo",
                prefixIcon: const Icon(Icons.email, color: Color(0xFF081A78)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ],
        ),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar", style: TextStyle(color: Colors.grey)),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF081A78),
            ),

            onPressed: () async {
              final id = user['id'];

              await DatabaseHelper.instance.updateUser(
                id,
                nameCtrl.text.trim(),
                emailCtrl.text.trim(),
              );

              setState(() {
                user['username'] = nameCtrl.text.trim();
                user['email'] = emailCtrl.text.trim();
              });

              if (!mounted) return;

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.green,
                  content: Text("Perfil actualizado correctamente"),
                ),
              );
            },

            child: const Text("Guardar", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> deleteAccount() async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        title: const Text(
          "Eliminar Cuenta",
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),

        content: const Text("¿Seguro que deseas eliminar tu cuenta?"),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),

            onPressed: () async {
              final id = user['id'];

              await DatabaseHelper.instance.deleteUser(id);

              if (!mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },

            child: const Text(
              "Eliminar",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),

      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF081A78)),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2EA7E0),

      appBar: AppBar(
        backgroundColor: const Color(0xFF081A78),
        centerTitle: true,

        title: const Text(
          "Mi Perfil",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(30),

            border: Border.all(color: const Color(0xFF081A78), width: 2),

            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
          ),

          child: Column(
            children: [
              Container(
                width: 120,
                height: 120,

                decoration: const BoxDecoration(
                  color: Color(0xFF081A78),
                  shape: BoxShape.circle,
                ),

                child: const Icon(Icons.person, color: Colors.white, size: 70),
              ),

              const SizedBox(height: 20),

              Text(
                user['username'] ?? '',
                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF081A78),
                ),
              ),

              const SizedBox(height: 5),

              Text(
                user['email'] ?? '',
                style: const TextStyle(color: Colors.black54, fontSize: 16),
              ),

              const SizedBox(height: 30),

              infoCard(Icons.person, "Usuario", user['username'] ?? ''),

              infoCard(Icons.email, "Correo Electrónico", user['email'] ?? ''),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  onPressed: editUserDialog,

                  icon: const Icon(Icons.edit, color: Colors.white),

                  label: const Text(
                    "Editar Perfil",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF081A78),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  onPressed: deleteAccount,

                  icon: const Icon(Icons.delete, color: Colors.white),

                  label: const Text(
                    "Eliminar Cuenta",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                      (route) => false,
                    );
                  },

                  icon: const Icon(Icons.logout, color: Color(0xFF081A78)),

                  label: const Text(
                    "Cerrar Sesión",
                    style: TextStyle(
                      color: Color(0xFF081A78),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF081A78)),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
