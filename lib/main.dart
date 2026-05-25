import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '',
      home: Nombre(),
    );
  }
}

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int contador = 0;

  void aumentar() {
    setState(() {
      contador++;
    });
  }

  void decrementar() {
    setState(() {
      contador--;
    });
  }

  void reiniciar() {
    setState(() {
      contador = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador basico')),
      body: Center(
        child: Column(
          children: [
            Text(
              '$contador',
              style: TextStyle(
                color: Colors.blueAccent,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: aumentar, child: Text('+')),
                ElevatedButton(onPressed: decrementar, child: Text('-')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: reiniciar, child: Text('Reiniciar')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Mensaje extends StatefulWidget {
  const Mensaje({super.key});

  @override
  State<Mensaje> createState() => _MensajeState();
}

class _MensajeState extends State<Mensaje> {
  String mensaje = "Este es el mensaje inicial";

  void cambiarMensaje() {
    setState(() {
      mensaje = "Se cambio el mensaje";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cambio de mensaje")),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              mensaje,
              style: const TextStyle(
                color: Colors.green,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: cambiarMensaje,
              child: const Text("Cambiar Mensaje"),
            ),
          ],
        ),
      ),
    );
  }
}

class Caja extends StatefulWidget {
  const Caja({super.key});

  @override
  State<Caja> createState() => _CajaState();
}

class _CajaState extends State<Caja> {
  Color ColorCaja = Colors.blue;
  String nombreColor = "Azul";

  void cambiarRojo() {
    setState(() {
      ColorCaja = Colors.red;
      nombreColor = "Rojo";
    });
  }

  void cambiarVerde() {
    setState(() {
      ColorCaja = Colors.green;
      nombreColor = "Verde";
    });
  }

  void cambiarAmarillo() {
    setState(() {
      ColorCaja = Colors.yellow;
      nombreColor = "Amarillo";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Color caja"), backgroundColor: Colors.blue),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: ColorCaja,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            SizedBox(height: 15),
            Text(
              nombreColor,
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            SizedBox(height: 15),
            ElevatedButton(onPressed: cambiarAmarillo, child: Text("Amarillo")),
            SizedBox(height: 5),
            ElevatedButton(onPressed: cambiarRojo, child: Text("Rojo")),
            SizedBox(height: 5),
            ElevatedButton(onPressed: cambiarVerde, child: Text("Verde")),
          ],
        ),
      ),
    );
  }
}

class MostrarOcultar extends StatefulWidget {
  const MostrarOcultar({super.key});

  @override
  State<MostrarOcultar> createState() => _MostrarOcultarState();
}

class _MostrarOcultarState extends State<MostrarOcultar> {
  bool mostrarTexto = false;

  void cambiarEstado() {
    setState(() {
      mostrarTexto = !mostrarTexto;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mostrar/Ocultar"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: cambiarEstado,
              child: Text(mostrarTexto ? "Ocultar Texto" : "Mostrar Texto"),
            ),
            SizedBox(height: 20),
            if (mostrarTexto)
              Text(
                "¡Hola! Este es el texto que se muestra u oculta.",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}

// StatefulWidget para ingresar un nombre y mostrar un saludo personalizado
class Nombre extends StatefulWidget {
  const Nombre({super.key});

  @override
  State<Nombre> createState() => _NombreState();
}

class _NombreState extends State<Nombre> {
  final TextEditingController controller = TextEditingController();
  String saludo = 'Escribe tu nombre';

  void mostrarSaludo() {
    setState(() {
      saludo = "Hola, ${controller.text}!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Saludo Personalizado"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(labelText: "Ingresa tu nombre"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: mostrarSaludo, child: Text("Saludar")),
            SizedBox(height: 20),
            Text(
              saludo,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

//EJERCICIOS

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicios Flutter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Contador()),
                );
              },
              child: const Text('Ejercicio 1: Contador'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Mensaje()),
                );
              },
              child: const Text('Ejercicio 2: Mensaje motivacional'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Caja()),
                );
              },
              child: const Text('Ejercicio 3: Cambiar color'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MostrarOcultar()),
                );
              },
              child: const Text('Ejercicio 4: Mostrar/ocultar'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NombreFormulario()),
                );
              },
              child: const Text('Ejercicio 5: Formulario'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ConfirmarAsistencia(),
                  ),
                );
              },
              child: const Text('Ejercicio 6: Asistencia'),
            ),
          ],
        ),
      ),
    );
  }
}

class NombreFormulario extends StatefulWidget {
  const NombreFormulario({super.key});

  @override
  State<NombreFormulario> createState() => _NombreFormularioState();
}

class _NombreFormularioState extends State<NombreFormulario> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController programaController = TextEditingController();
  final TextEditingController ciudadController = TextEditingController();
  String resultado = 'Completa los campos y presiona enviar.';

  void enviarFormulario() {
    String nombre = nombreController.text;
    String programa = programaController.text;
    String ciudad = ciudadController.text;

    setState(() {
      resultado = 'Hola, $nombre. Estudias $programa y vives en $ciudad.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulario')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: programaController,
              decoration: const InputDecoration(labelText: 'Programa'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: ciudadController,
              decoration: const InputDecoration(labelText: 'Ciudad'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: enviarFormulario,
              child: const Text('Enviar'),
            ),
            const SizedBox(height: 20),
            Text(
              resultado,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class ConfirmarAsistencia extends StatefulWidget {
  const ConfirmarAsistencia({super.key});

  @override
  State<ConfirmarAsistencia> createState() => _ConfirmarAsistenciaState();
}

class _ConfirmarAsistenciaState extends State<ConfirmarAsistencia> {
  bool asistencia = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar asistencia')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CheckboxListTile(
              title: const Text('Confirmar asistencia'),
              value: asistencia,
              onChanged: (value) {
                setState(() {
                  asistencia = value ?? false;
                });
              },
            ),
            const SizedBox(height: 20),
            Text(
              asistencia ? 'Asistencia confirmada' : 'Asistencia pendiente',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
