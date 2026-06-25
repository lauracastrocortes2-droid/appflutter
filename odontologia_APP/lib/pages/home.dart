import 'package:flutter/material.dart';
import 'login.dart';
import 'profile.dart';

class HomePage extends StatelessWidget {
  final Map? usuario;

  const HomePage({super.key, this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2EA7E0),

      appBar: AppBar(
        backgroundColor: const Color(0xFF081A78),
        elevation: 8,
        title: const Text(
          "Clínica Odontológica",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.home, color: Colors.white),
            onPressed: () {},
          ),

          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              if (usuario == null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProfilePage(usuario: usuario!),
                  ),
                );
              }
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            const Text(
              "BIENVENIDO",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081A78),
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 10),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Dr. Wilson Montenegro\nOdontología General y Especializada",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF081A78),
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),

                  border: Border.all(color: const Color(0xFF081A78), width: 2),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(23),
                      ),

                      child: Image.network(
                        'https://images.unsplash.com/photo-1588776814546-1ffcf47267a5',
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(20),

                      child: Column(
                        children: [
                          const Text(
                            "INTRODUCCIÓN",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF081A78),
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Luce la mejor sonrisa con el Dr. Wilson Montenegro.\n\n"
                            "Contamos con tratamientos odontológicos modernos y personalizados para niños, jóvenes y adultos.\n\n"
                            "Nuestro objetivo es brindarte una atención profesional, segura y de calidad.",
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade800,
                              height: 1.7,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Container(
                height: 250,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),

                  border: Border.all(color: const Color(0xFF081A78), width: 2),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(23),

                  child: Image.network(
                    'https://images.unsplash.com/photo-1629909613654-28e377c37b09',
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Row(
                children: [
                  Expanded(
                    child: _infoCard(
                      Icons.medical_services,
                      "Experiencia",
                      "Atención profesional",
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _infoCard(
                      Icons.favorite,
                      "Calidad",
                      "Tratamientos seguros",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Container(
              width: double.infinity,
              color: const Color(0xFF081A78),

              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),

              child: const Column(
                children: [
                  Icon(Icons.medical_services, color: Colors.white, size: 45),

                  SizedBox(height: 10),

                  Text(
                    "Dr. Wilson Montenegro",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    "Odontología General y Especializada",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),

                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.phone, color: Colors.white70, size: 18),

                      SizedBox(width: 5),

                      Text(
                        "313 577 9164",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.location_on, color: Colors.white70, size: 18),

                      SizedBox(width: 5),

                      Text(
                        "Bogotá, Colombia",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoCard(IconData icon, String titulo, String descripcion) {
    return Container(
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),

      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF081A78), size: 35),

          const SizedBox(height: 10),

          Text(
            titulo,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF081A78),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            descripcion,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
