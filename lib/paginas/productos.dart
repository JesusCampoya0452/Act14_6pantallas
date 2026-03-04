import 'package:flutter/material.dart';

class Productos extends StatelessWidget {
  const Productos({super.key});

  final List<Map<String, String>> productos = const [
    {
      'imagen': 'https://raw.githubusercontent.com/JesusCampoya0452/Imagenes-para-Flutter-6j-11-de-febrero-2026/refs/heads/main/detergente1.jpg',
    },
    {
      'imagen': 'https://raw.githubusercontent.com/JesusCampoya0452/Imagenes-para-Flutter-6j-11-de-febrero-2026/refs/heads/main/jabon.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Lavandería", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: const [
          Icon(Icons.account_circle, color: Colors.white),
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
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 30,
                    child: Icon(Icons.wash, color: Colors.blue),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Menú Principal",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),
            _crearOpcion(Icons.home, "Inicia Sesión", context, '/'),
            _crearOpcion(Icons.local_laundry_service, "Productos", context, '/productos'),
            _crearOpcion(Icons.star, "Inicio R.", context, '/inicio_rapido'),
            _crearOpcion(Icons.contact_support, "Nosotros", context, '/nosotros'),
          ],
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0),
            child: Text(
              "Productos",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final producto = productos[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/detalle_producto',
                        arguments: producto,
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            producto['imagen']!,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              height: 200,
                              color: Colors.grey,
                              child: const Icon(Icons.broken_image, size: 50),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _crearOpcion(IconData icono, String titulo, BuildContext context, String ruta) {
    return ListTile(
      leading: Icon(icono, color: Colors.blue),
      title: Text(titulo),
      onTap: () {
        Navigator.pop(context);
        if (ModalRoute.of(context)?.settings.name != ruta) {
          Navigator.pushNamed(context, ruta);
        }
      },
    );
  }
}
