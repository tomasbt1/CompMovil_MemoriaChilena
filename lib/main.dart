import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); // Inicia la aplicación
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Oculta la bandera de debug
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Color de fondo de la pantalla
      ),
      home: const HomeScreen(), // Pantalla principal
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          buildHeader(), // Encabezado con logo y barra de búsqueda
          buildMenuBar(), // Barra de menú
          Container(
            height: 8,
            color: Colors.red, // Línea roja bajo el menú
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Temas", // Título de la sección
                  style: TextStyle(
                    color: Color.fromARGB(255, 255, 17, 0), // Color rojo
                    fontSize: 28,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Divider(color: Color.fromARGB(137, 0, 0, 0)), // Línea divisoria
                const SizedBox(height: 10),
                buildSectionTitle("Arquitectura y urbanismo (22)"), // Título
                const SizedBox(height: 15),
                buildSectionTitle("Ciencia y tecnología (39)"), // Título

                // Subtítulos
                buildSubItem("Innovación tecnológica (18)"),
                buildSubItem("Investigación científica (20)"), 
                buildSubItem("Transporte y telecomunicaciones (12)"), 
                const SizedBox(height: 20),
                buildSectionTitle("Personajes (363)"), // Título

                // Subtítulo
                buildSubItem("Artistas y fotógrafos (17)"),
                buildSubItem("Científicos y naturalistas (17)"),
                buildSubItem("Cronistas de Indias (3)"),
                buildSubItem("Diplomáticos (22)"),
                buildSubItem("Educadores (18)"),
                buildSubItem("Escritores (207)"),
                buildSubItem("Gente de teatro (12)"),
                buildSubItem("Historiadores (23)"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Encabezado con logo y barra de búsqueda
  Widget buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Column(
        children: [
          Row(
            children: [
              Image.asset('assets/logo.png', height: 50), // Logo
              const Spacer(),
              const Text(
                "BND", // Siglas de Biblioteca Nacional Digital
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color.fromARGB(255, 112, 112, 112)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 40, 
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar', // Texto en el campo de búsqueda
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(2),
                        borderSide: const BorderSide(color: Colors.grey, width: 1),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
              ),
              Container(
                color: const Color.fromARGB(255, 255, 17, 0), // Color del botón de búsqueda
                height: 40, 
                width: 80,
                child: IconButton(
                  icon: const Icon(Icons.search, color: Colors.white), // Icono de búsqueda
                  onPressed: () {},
                  iconSize: 28,
                ),
              ),
              Container(
                color: const Color.fromARGB(255, 255, 17, 0), // Color del botón de configuración
                height: 40,  
                width: 40,
                child: IconButton(
                  icon: const Icon(Icons.settings, color: Colors.white), // Icono de configuración
                  onPressed: () {},
                  iconSize: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Barra de menú con icono y texto
  Widget buildMenuBar() {
    return Container(
      color: const Color.fromARGB(255, 255, 115, 0), // Color de la barra de menú
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.menu, // Icono del menú
            color: Colors.white,
            size: 40,
          ),
          SizedBox(width: 10),
          Text(
            "Menú", // Texto del menú
            style: TextStyle(
              color: Colors.black, // Color negro para el texto
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // Título de las secciones
  Widget buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  // Subtítulo de cada sección
  Widget buildSubItem(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, top: 5),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
    );
  }
}
