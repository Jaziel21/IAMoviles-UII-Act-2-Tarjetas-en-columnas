import 'package:flutter/material.dart';

class PantallaTarjetas extends StatelessWidget {
  const PantallaTarjetas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Librería AJMG'),
        automaticallyImplyLeading: false, // Esto quita el ícono del menú
      ),
      body: Container(
        color: Theme.of(context).colorScheme.surface, // CORREGIDO: de background a surface
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            ItemTarjeta(seccion: 'Categoría: Clásicos', titulo: 'Literatura Universal', imgPath: 'lib/assets/imagenes/catalogo.PNG'),
            ItemTarjeta(seccion: 'Categoría: Best Sellers', titulo: 'Novelas de Suspenso', imgPath: 'lib/assets/imagenes/inicio.PNG'),
            ItemTarjeta(seccion: 'Categoría: Niños', titulo: 'Cuentos Infantiles', imgPath: 'lib/assets/imagenes/bibliotecario.PNG'),
            ItemTarjeta(seccion: 'Categoría: Académico', titulo: 'Enciclopedias', imgPath: 'lib/assets/imagenes/biblioteca.PNG'),
            ItemTarjeta(seccion: 'Categoría: Eventos', titulo: 'Club de Lectura', imgPath: 'lib/assets/imagenes/club de lectura.PNG'),
          ],
        ),
      ),
    );
  }
}

// Widget Interno para las Tarjetas (Estilo findomain/GitHub)
class ItemTarjeta extends StatefulWidget {
  final String seccion;
  final String titulo;
  final String imgPath;

  const ItemTarjeta({super.key, required this.seccion, required this.titulo, required this.imgPath});

  @override
  State<ItemTarjeta> createState() => _ItemTarjetaState();
}

class _ItemTarjetaState extends State<ItemTarjeta> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) => setState(() => _isHovering = true),
      onExit: (event) => setState(() => _isHovering = false),
      child: Card(
        elevation: _isHovering ? 10 : 2,
        // CORREGIDO: withOpacity a withAlpha para evitar la advertencia de desaprobación
        shadowColor: _isHovering 
            ? Theme.of(context).colorScheme.secondary.withAlpha(178) // ~70% de opacidad
            : Colors.black.withAlpha(51), // ~20% de opacidad
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Imagen cuadrada lateral
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  widget.imgPath,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[300],
                      child: Icon(Icons.image_not_supported, color: Colors.grey[600]),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              // Textos
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.seccion,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.titulo,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
