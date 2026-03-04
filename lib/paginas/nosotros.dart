import 'package:flutter/material.dart';

class PaginaNosotros extends StatelessWidget {
  const PaginaNosotros({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Lavanderia", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.blue,
        actions: const [
          Icon(Icons.account_circle),
          SizedBox(width: 10),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(backgroundColor: Colors.white, radius: 30, child: Icon(Icons.wash)),
                  SizedBox(height: 10),
                  Text("Menú Principal", style: TextStyle(color: Colors.white, fontSize: 20)),
                ],
              ),
            ),
            _crearOpcion(Icons.home, "Inicia Sesion", context, '/'),
            _crearOpcion(Icons.local_laundry_service, "Productos", context, '/productos'),
            _crearOpcion(Icons.star, "Inicio R.", context, '/inicio_rapido'),
            _crearOpcion(Icons.contact_support, "Nosotros", context, '/nosotros'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Nosotros",
                style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/productos'),
                child: Image.network(
                  'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?q=80&w=500',
                  width: 300,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  "Somos una lavandería comprometida con el cuidado de tus prendas, utilizando la mejor tecnología y productos biodegradables para un acabado perfecto.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _crearOpcion(IconData icono, String titulo, BuildContext context, String ruta) {
    return ListTile(
      leading: Icon(icono, color: Colors.blue),
      title: Text(titulo),
      onTap: () {
        Navigator.pop(context); // Cierra el drawer
        Navigator.pushNamed(context, ruta);
      },
    );
  }
}