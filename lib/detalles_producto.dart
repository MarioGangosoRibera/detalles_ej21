import 'package:flutter/material.dart';
import 'main.dart';

class DetallesProducto extends StatelessWidget {
  final Producto producto;

  const DetallesProducto({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(producto.nombre)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nombre: ${producto.nombre}', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Precio: ${producto.precio}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text('Descripción:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            SizedBox(height: 5),
            Text(producto.descripcion, style: TextStyle(fontSize: 16)),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: (){
                  Navigator.pop(context);
                }, 
                child: Text('Volver')
              ),
            )
          ],
        ),
      ),
    );
  }
}
