import 'package:flutter/material.dart';
import 'package:myapp/paginas/cargando.dart';
import 'package:myapp/paginas/detalle_producto.dart';
import 'package:myapp/paginas/inicio_rapido.dart';
import 'package:myapp/paginas/nosotros.dart';
import 'package:myapp/paginas/productos.dart';

void main() {
  runApp(const MiAppCampoya());
}

class MiAppCampoya extends StatelessWidget {
  const MiAppCampoya({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navegación Campoya 6J',
      initialRoute: '/',
      routes: {
        '/': (context) => const Pagina1(),
        '/nosotros': (context) => const PaginaNosotros(),
        '/inicio_rapido': (context) => const PaginaInicio(),
        '/productos': (context) => const Productos(),
        '/detalle_producto': (context) {
          final producto = ModalRoute.of(context)!.settings.arguments as Map<String, String>;
          return DetalleProducto(producto: producto);
        }
      },
    );
  }
}
