# myapp

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
<img width="285" height="486" alt="image" src="https://github.com/user-attachments/assets/54e61098-9741-47c7-8e40-51064e27fa3c" />
<img width="1215" height="562" alt="image" src="https://github.com/user-attachments/assets/572e490c-5931-4ae4-9284-0c03342defee" />
## Promt para IAMoviles UII  Act 2 Tarjetas en columnas
Rol: Eres un desarrollador experto en Flutter.

Objetivo: Crear una aplicación de una sola página en Flutter que muestre un catálogo de categorías de libros. La aplicación debe tener un diseño visual muy específico, moderno y elegante, sin menús de navegación ni funcionalidades complejas.

Contexto: La aplicación es para una librería ficticia llamada "Librería AJMG". El enfoque principal es el diseño y la presentación visual de las categorías en formato de tarjetas interactivas.

1. Configuración del Proyecto:

Crea un nuevo proyecto de Flutter.
La aplicación constará de una sola pantalla principal que mostrará el catálogo.
2. Diseño y Tema General (Archivo lib/main.dart):

Paleta de Colores "Exótica":

Color Primario: Un púrpura profundo y rico (#4A0072).
Color de Acento/Secundario: Un dorado vibrante (#FFD700).
Color de Fondo (Superficie): Un crema muy pálido (#FFF8E1).
Tipografía con google_fonts:

Añade el paquete google_fonts al pubspec.yaml.
Títulos principales (Display): Usa la fuente "Playfair Display", en negrita.
Títulos de tarjetas y cuerpo de texto: Usa la fuente "Montserrat".
Configuración del ThemeData (Material 3):

Habilita useMaterial3.
colorScheme: Configúralo usando ColorScheme.fromSeed() con el color primario como seedColor. Asigna explícitamente los colores primary, secondary y surface con la paleta definida.
textTheme: Define un TextTheme usando las google_fonts especificadas.
appBarTheme:
backgroundColor: Color primario.
foregroundColor: Blanco (para el texto y los iconos).
titleTextStyle: "Playfair Display", 24, en negrita.
cardTheme:
color: Blanco.
surfaceTintColor: Blanco.
elevation: 2 (base).
shape: RoundedRectangleBorder con un radio de 4.
3. Estructura de la Pantalla Principal (Archivo lib/LasPaginas/pantalla_tarjetas.dart):

Scaffold y AppBar:

La pantalla debe ser un Scaffold.
La AppBar debe mostrar el título "Librería AJMG".
Importante: Elimina por completo el botón o ícono de menú de la AppBar. La propiedad automaticallyImplyLeading debe ser false.
Cuerpo de la Pantalla (body):

El body debe ser un Container con su color de fondo tomado del Theme.of(context).colorScheme.surface.
Dentro del Container, utiliza un ListView para mostrar una lista de tarjetas. Añade un padding de 16 en todos los lados del ListView.
4. Diseño del Widget de Tarjeta (ItemTarjeta):

Crea un StatefulWidget personalizado llamado ItemTarjeta. Este widget recibirá:

seccion (String): El texto de la categoría (ej: 'Categoría: Clásicos').
titulo (String): El título principal de la tarjeta (ej: 'Literatura Universal').
imgPath (String): La ruta local a la imagen de la tarjeta.
Estructura de la Tarjeta:

Debe ser un Card con un Padding interno y un Row como hijo principal.
El Row contendrá una imagen a la izquierda y una columna de textos a la derecha.
Imagen de la Tarjeta:

Usa Image.asset para mostrar la imagen.
Debe tener un tamaño de 80x80.
Aplica un ClipRRect con un radio de 4 para que los bordes de la imagen sean ligeramente redondeados.
Textos de la Tarjeta:

La columna de textos contendrá dos Text widgets:
El primero muestra la seccion con un estilo bodyMedium y un color Colors.black54.
El segundo muestra el titulo con el estilo titleLarge del tema.
Interactividad (Efecto Hover):

Envuelve la Card en un MouseRegion.
Usa una variable de estado _isHovering (booleana).
En onEnter, establece _isHovering a true.
En onExit, establécelo a false.
Efecto visual:
elevation: Si _isHovering es true, la elevación debe ser 10; si no, 2.
shadowColor: Si _isHovering es true, el color de la sombra debe ser el color secundario del tema (dorado) con una opacidad del 70% (.withAlpha(178)). Si no, debe ser negro con una opacidad del 20% (.withAlpha(51)).
5. Contenido del Catálogo:

En el ListView de la pantalla principal, crea 5 instancias del widget ItemTarjeta con los siguientes datos:

seccion: 'Categoría: Clásicos', titulo: 'Literatura Universal', imgPath: 'lib/assets/imagenes/catalogo.PNG'
seccion: 'Categoría: Best Sellers', titulo: 'Novelas de Suspenso', imgPath: 'lib/assets/imagenes/inicio.PNG'
seccion: 'Categoría: Niños', titulo: 'Cuentos Infantiles', imgPath: 'lib/assets/imagenes/bibliotecario.PNG'
seccion: 'Categoría: Académico', titulo: 'Enciclopedias', imgPath: 'lib/assets/imagenes/biblioteca.PNG'
seccion: 'Categoría: Eventos', titulo: 'Club de Lectura', imgPath: 'lib/assets/imagenes/club de lectura.PNG'
