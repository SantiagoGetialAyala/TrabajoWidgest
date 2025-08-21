import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MenuScreen(),
    );
  }
}

// ------------------- PANTALLA MENÚ -------------------
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const LayoutScreen()));
              },
              child: const Text("Example Layout"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const CounterScreen()));
              },
              child: const Text("Example Counter"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const ListScreen()));
              },
              child: const Text("List Example"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const ExtraScreen()));
              },
              child: const Text("Extra Module"),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------- PANTALLA LAYOUT -------------------
class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Example Layout")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 80, height: 80, color: Colors.red),
                Container(width: 80, height: 80, color: Colors.blue),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.green,
              child: const Text("Texto superpuesto",
                  style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            const ListTile(title: Text("Elemento 1")),
            const ListTile(title: Text("Elemento 2")),
          ],
        ),
      ),
    );
  }
}

// ------------------- PANTALLA COUNTER -------------------
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;

  void increment() => setState(() => counter++);
  void decrement() => setState(() => counter--);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Example Counter")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Contador: $counter", style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: increment, child: const Text("Aumentar")),
                const SizedBox(width: 20),
                ElevatedButton(onPressed: decrement, child: const Text("Disminuir")),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ------------------- PANTALLA LISTA -------------------
class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(20, (index) => "Elemento ${index + 1}");

    return Scaffold(
      appBar: AppBar(title: const Text("Example List")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.list),
            title: Text(items[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ------------------- PANTALLA EXTRA -------------------
class ExtraScreen extends StatelessWidget {
  const ExtraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = [
      {"color": Colors.red, "name": "Rojo"},
      {"color": Colors.blue, "name": "Azul"},
      {"color": Colors.green, "name": "Verde"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Extra Module - Colores")),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columnas
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: colors.length,
        itemBuilder: (context, index) {
          final item = colors[index];
          return GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Seleccionaste: ${item["name"]}")),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: item["color"] as Color,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  item["name"] as String,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
