
import 'package:flutter/material.dart';

void main() {
  runApp(const BosquejosApp());
}

class BosquejosApp extends StatelessWidget {
  const BosquejosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bosquejos Bíblicos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB68A42),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F6F0),
        useMaterial3: true,
      ),
      home: const InicioPage(),
    );
  }
}

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF17263D),
        foregroundColor: Colors.white,
        title: const Text('BOSQUEJOS BÍBLICOS'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(
                Icons.menu_book_rounded,
                size: 90,
                color: Color(0xFFB68A42),
              ),
              const SizedBox(height: 20),
              const Text(
                'Prepara tu mensaje bíblico',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17263D),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Crea predicaciones, estudios y enseñanzas '
                'fundamentados en la Palabra de Dios.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF17263D),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(18),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CrearPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('CREAR BOSQUEJO'),
                ),
              ),
              const SizedBox(height: 15),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        '2 Timoteo 3:16',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Toda la Escritura es inspirada por Dios.',
                        textAlign: TextAlign.center,
                      ),
                    ],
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

class CrearPage extends StatefulWidget {
  const CrearPage({super.key});

  @override
  State<CrearPage> createState() => _CrearPageState();
}

class _CrearPageState extends State<CrearPage> {
  final TextEditingController controller = TextEditingController();

  String tipo = 'Tema bíblico';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear bosquejo'),
        backgroundColor: const Color(0xFF17263D),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            '¿Qué deseas estudiar?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            initialValue: tipo,
            decoration: const InputDecoration(
              labelText: 'Tipo de bosquejo',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Tema bíblico',
                child: Text('Por tema bíblico'),
              ),
              DropdownMenuItem(
                value: 'Texto bíblico',
                child: Text('Por texto bíblico'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  tipo = value;
                });
              }
            },
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: tipo,
              hintText: tipo == 'Tema bíblico'
                  ? 'Ejemplo: La fe'
                  : 'Ejemplo: Juan 15:1-8',
            ),
          ),
          const SizedBox(height: 25),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17263D),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(18),
            ),
            onPressed: () {
              if (controller.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Escribe un tema o una cita bíblica.'),
                  ),
                );
                return;
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Formulario listo para conectar la inteligencia artificial.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.auto_awesome),
            label: const Text('GENERAR BOSQUEJO'),
          ),
        ],
      ),
    );
  }
}
