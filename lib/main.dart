import 'package:detalles_21/detalles_producto.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ListaProductos(),
    );
  }
}

class Producto {
  final String nombre;
  final double precio;
  final String descripcion;

  Producto(
      {required this.nombre, required this.precio, required this.descripcion});
}

class ListaProductos extends StatelessWidget {
  ListaProductos({super.key});

  final List<Producto> productos = [
    Producto(
        nombre: 'Portatil', precio: 800.99, descripcion: 'Portatil gammin'),
    Producto(nombre: 'Raton', precio: 35, descripcion: 'Ratón ergonómico'),
    Producto(nombre: 'Teclado', precio: 79.95, descripcion: 'Teclado mecánico')
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de productos')),
      body: ListView.builder(
          itemCount: productos.length,
          itemBuilder: (context, index) {
            final producto = productos[index];
            return ListTile(
              title: Text(producto.nombre),
              subtitle: Text('Precio: ${producto.precio}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          DetallesProducto(producto: producto)),
                );
              },
            );
          }),
    );
  }
}
