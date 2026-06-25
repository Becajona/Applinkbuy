import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.lightBlue),
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'LINK BUY'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String? _selectedProduct;

  List<String> _products = [
    'Product A',
    'Product B',
    'Product C',
    'Product D',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        title: Row(
          children: [
            const Icon(Icons.lock), // Icono de candado (login)
            const SizedBox(width: 8), // Espacio entre iconos y texto
            Text(widget.title),
            const SizedBox(width: 8), // Espacio entre texto y siguiente icono
            const Icon(Icons.shopping_cart), // Icono de carrito de compras
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Welcome to LINK BUY!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Acción cuando se presiona el botón de inicio de sesión
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 40),
            const Text(
              'Certificaciones y Tutoriales',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _selectedProduct,
              onChanged: (value) {
                setState(() {
                  _selectedProduct = value;
                });
              },
              items: _products.map((product) {
                return DropdownMenuItem<String>(
                  value: product,
                  child: Text(product),
                );
              }).toList(),
              decoration: InputDecoration(
                labelText: 'Seleccione un producto',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
