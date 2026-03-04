import 'package:flutter/material.dart';

class Pagina1 extends StatelessWidget {
  const Pagina1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen presionable que navega a la página de "Nosotros"
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/nosotros'),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://images.unsplash.com/photo-1545173168-9f1947eebb7f?q=80&w=500', 
                  width: 250,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Jesus Campoya 6J",
              style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ],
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
