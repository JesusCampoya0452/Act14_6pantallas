import 'package:flutter/material.dart';

class DetalleProducto extends StatelessWidget {
  final Map<String, String> producto;

  const DetalleProducto({super.key, required this.producto});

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
      body:Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.network(
                producto['imagen'] ?? 'https://via.placeholder.com/150',
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 100),
              ),
              const SizedBox(height: 16.0),
              Text(
                producto['nombre'] ?? 'Sin nombre',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8.0),
              Text(
                producto['info'] ?? 'Sin descripción disponible',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24.0), // Espacio antes del botón
              ElevatedButton(
                onPressed: null, // <--- IMPORTANTE: Al ser null, el botón no funciona
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // Color verde
                  disabledBackgroundColor: Colors.green.withOpacity(0.6), // Verde un poco más opaco para notar que no es clickeable
                  foregroundColor: Colors.white, // Color del texto
                  disabledForegroundColor: Colors.white,
                ),
                child: const Text("Pedir"),
              ),
            ],
          ),
        ),
      ),
    );
  } // <--- AQUÍ FALTABA ESTA LLAVE PARA CERRAR LA CLASE

  // El método debe estar fuera de build, pero puede estar dentro de la clase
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