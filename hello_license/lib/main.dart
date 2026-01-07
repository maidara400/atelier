import 'package:flutter/material.dart';
import 'widgets/custom_card.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 66, 6, 171)),
      ),
      home: const MyHomePage(title: 'Accueil'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  

  void _incrementCounter() {
    setState(() {
      
      _counter++;
    });
  }
  void _decrementCounter() {
    setState(() {
      
      _counter--;
    });
  }
   void _resetCounter() {
    setState(() {
      
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
       
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
       
        title: Text(widget.title),
      ),
      body: Center(
       
        child: Column(
         
          mainAxisAlignment: .center,
          children: [
            const Text('Le nombre de fois que le bouton a ete appuye :'),
            
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          const SizedBox(height: 20),

          /* CustomCard(
            title: 'Compteur',
            icon: Icons.countertops,
            imageAsset: 'assets/images/avatar.jpg',
          ), */
          Image.asset(
  'assets/images/logo.png',
  width: 100,
)

          
          ],
        ),
      ),
        floatingActionButton: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          heroTag: 'minus',
          onPressed: _decrementCounter,
          child: const Icon(Icons.remove),
        ),
        const SizedBox(width: 16),
        FloatingActionButton(
          heroTag: 'plus',
          onPressed: _incrementCounter,
          child: const Icon(Icons.add),
        ),
         FloatingActionButton(
          heroTag: 'reset',
          onPressed: _resetCounter,
          child: const Icon(Icons.refresh),
        ),
      ],
    ),

    );
  }
}



/* 
Scaffold(
  appBar: AppBar(
    title: const Text('Demo Widgets'),
  ),
  body: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: const [
                Icon(Icons.person, size: 40),
                SizedBox(height: 8),
                Text('Profil utilisateur'),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        TextField(
          decoration: InputDecoration(
            labelText: 'Email',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: () {},
          child: const Text('Envoyer'),
        ),
      ],
    ),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: const Icon(Icons.add),
  ),
);

*/