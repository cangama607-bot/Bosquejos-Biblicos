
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
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB68A42),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F6F0),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            const Icon(
              Icons.menu_book_rounded,
              size: 85,
              color: Color(0xFFB68A42),
            ),
            const SizedBox(height: 15),
            const Text(
              'Prepara tu mensaje bíblico',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17263D),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Crea bosquejos, estudios y enseñanzas '
              'fundamentados en la Palabra de Dios.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 35),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17263D),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CrearPage(),
                  ),
                );
              },
              icon: const Icon(Icons.auto_awesome),
              label: const Text('CREAR BOSQUEJO'),
            ),
            const SizedBox(height: 15),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(18),
                foregroundColor: const Color(0xFF17263D),
              ),
              onPressed: () {},
              icon: const Icon(Icons.library_books),
              label: const Text('MIS BOSQUEJOS'),
            ),
            const SizedBox(height: 30),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Column(
                  children: [
                    Text(
                      '2 Timoteo 3:16',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 8),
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
    );
  }
}

class CrearPage extends StatefulWidget {
  const CrearPage({super.key});

  @override
  State<CrearPage> createState() => _CrearPageState();
}

class _CrearPageState extends State<CrearPage> {
  final TextEditingController temaController =
      TextEditingController();

  String tipo = 'Por tema bíblico';

  @override
  void dispose() {
    temaController.dispose();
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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '¿Cómo deseas crear tu bosquejo?',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: tipo,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Tipo de bosquejo',
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Por tema bíblico',
                  child: Text('Por tema bíblico'),
                ),
                DropdownMenuItem(
                  value: 'Por texto bíblico',
                  child: Text('Por texto bíblico'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  tipo = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            TextField(
              controller: temaController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: tipo == 'Por tema bíblico'
                    ? 'Escribe el tema'
                    : 'Escribe la cita bíblica',
                hintText: tipo == 'Por tema bíblico'
                    ? 'Ejemplo: La importancia de la oración'
                    : 'Ejemplo: Juan 15:1-8',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () {
                if (temaController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Escribe un tema o texto bíblico'),
                    ),
                  );
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Formulario preparado. Próximamente conectaremos la IA.',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.auto_awesome),
              label: const Text('GENERAR BOSQUEJO'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17263D),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
