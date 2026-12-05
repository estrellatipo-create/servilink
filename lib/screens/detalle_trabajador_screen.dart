
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/trabajador.dart';
import '../services/database_service.dart';
import 'registro_trabajador_screen.dart';

class DetalleTrabajadorScreen extends StatefulWidget {
  final Trabajador trabajador;

  const DetalleTrabajadorScreen({
    super.key,
    required this.trabajador,
  });

  @override
  State<DetalleTrabajadorScreen> createState() =>
      _DetalleTrabajadorScreenState();
}

class _DetalleTrabajadorScreenState
    extends State<DetalleTrabajadorScreen> {
  late Trabajador trabajador;

  @override
  void initState() {
    super.initState();
    trabajador = widget.trabajador;
  }

  Future<void> contactarTrabajador() async {
    final numero = trabajador.telefono.replaceAll(RegExp(r'\D'), '');
    final url = Uri.parse('https://wa.me/51$numero');

    try {
      if (!await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      )) {
        throw Exception('No se pudo abrir WhatsApp');
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo abrir WhatsApp.'),
        ),
      );
    }
  }

  Future<void> editarTrabajador() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            RegistroTrabajadorScreen(trabajador: trabajador),
      ),
    );

    if (resultado is Trabajador && mounted) {
      setState(() {
        trabajador = resultado;
      });
      Navigator.pop(context, true);
    }
  }

  Future<void> eliminarTrabajador() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar trabajador'),
        content: const Text(
          '¿Estás seguro de que deseas eliminar este registro?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar == true && trabajador.id != null) {
      await DatabaseService.instance.eliminarTrabajador(
        trabajador.id!,
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil del trabajador'),
        backgroundColor: const Color(0xFF1769AA),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: editarTrabajador,
            icon: const Icon(Icons.edit),
            tooltip: 'Editar',
          ),
          IconButton(
            onPressed: eliminarTrabajador,
            icon: const Icon(Icons.delete),
            tooltip: 'Eliminar',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFDCEBFA),
              child: Icon(
                Icons.engineering,
                size: 65,
                color: Color(0xFF1769AA),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              trabajador.nombre,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Chip(
              avatar: const Icon(Icons.handyman, size: 18),
              label: Text(trabajador.especialidad),
            ),
            const SizedBox(height: 25),
            detalle(
              Icons.phone,
              'Celular',
              trabajador.telefono,
            ),
            detalle(
              Icons.location_on,
              'Zona de trabajo',
              trabajador.direccion,
            ),
            detalle(
              Icons.description,
              'Servicios que ofrece',
              trabajador.descripcion,
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                onPressed: contactarTrabajador,
                icon: const Icon(Icons.chat),
                label: const Text('Contactar por WhatsApp'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detalle(IconData icono, String titulo, String contenido) {
    return Card(
      margin: const EdgeInsets.only(bottom: 13),
      child: ListTile(
        leading: Icon(
          icono,
          color: const Color(0xFF1769AA),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(contenido),
      ),
    );
  }
}
