
import 'package:flutter/material.dart';
import '../models/trabajador.dart';
import '../services/database_service.dart';

class RegistroTrabajadorScreen extends StatefulWidget {
  final Trabajador? trabajador;

  const RegistroTrabajadorScreen({
    super.key,
    this.trabajador,
  });

  @override
  State<RegistroTrabajadorScreen> createState() =>
      _RegistroTrabajadorScreenState();
}

class _RegistroTrabajadorScreenState
    extends State<RegistroTrabajadorScreen> {
  final _formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final telefonoController = TextEditingController();
  final direccionController = TextEditingController();
  final descripcionController = TextEditingController();

  String especialidad = 'Gasfitero';
  bool guardando = false;

  final List<String> especialidades = [
    'Gasfitero',
    'Electricista',
    'Carpintero',
    'Técnico',
    'Pintor',
    'Albañil',
    'Otro',
  ];

  @override
  void initState() {
    super.initState();

    final trabajador = widget.trabajador;

    if (trabajador != null) {
      nombreController.text = trabajador.nombre;
      telefonoController.text = trabajador.telefono;
      direccionController.text = trabajador.direccion;
      descripcionController.text = trabajador.descripcion;
      especialidad = trabajador.especialidad;
    }
  }

  Future<void> guardarTrabajador() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      guardando = true;
    });

    try {
      final trabajador = Trabajador(
        id: widget.trabajador?.id,
        nombre: nombreController.text.trim(),
        telefono: telefonoController.text.trim(),
        especialidad: especialidad,
        direccion: direccionController.text.trim(),
        descripcion: descripcionController.text.trim(),
      );

      if (widget.trabajador == null) {
        await DatabaseService.instance.insertarTrabajador(trabajador);
      } else {
        await DatabaseService.instance.actualizarTrabajador(trabajador);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.trabajador == null
                ? 'Trabajador registrado correctamente'
                : 'Datos actualizados correctamente',
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, trabajador);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al guardar: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          guardando = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    telefonoController.dispose();
    direccionController.dispose();
    descripcionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.trabajador != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          editando ? 'Editar trabajador' : 'Registro de trabajador',
        ),
        backgroundColor: const Color(0xFF1769AA),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                editando
                    ? 'Actualiza tus datos'
                    : 'Ofrece tus servicios en ServiLink',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              campoTexto(
                nombreController,
                'Nombre completo',
                Icons.person,
              ),
              const SizedBox(height: 16),
              campoTexto(
                telefonoController,
                'Número de celular',
                Icons.phone,
                teclado: TextInputType.phone,
                telefono: true,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: especialidad,
                decoration: const InputDecoration(
                  labelText: 'Especialidad',
                  prefixIcon: Icon(Icons.handyman),
                  border: OutlineInputBorder(),
                ),
                items: especialidades.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (valor) {
                  if (valor != null) {
                    setState(() {
                      especialidad = valor;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              campoTexto(
                direccionController,
                'Dirección o zona de trabajo',
                Icons.location_on,
              ),
              const SizedBox(height: 16),
              campoTexto(
                descripcionController,
                'Describe los servicios que ofreces',
                Icons.description,
                maxLineas: 4,
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: guardando ? null : guardarTrabajador,
                  icon: const Icon(Icons.save),
                  label: Text(
                    guardando ? 'Guardando...' : 'Guardar',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget campoTexto(
    TextEditingController controller,
    String etiqueta,
    IconData icono, {
    TextInputType teclado = TextInputType.text,
    int maxLineas = 1,
    bool telefono = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: teclado,
      maxLines: maxLineas,
      decoration: InputDecoration(
        labelText: etiqueta,
        prefixIcon: Icon(icono),
        border: const OutlineInputBorder(),
      ),
      validator: (valor) {
        if (valor == null || valor.trim().isEmpty) {
          return 'Completa este campo';
        }

        if (telefono &&
            !RegExp(r'^[0-9]{9}$').hasMatch(valor.trim())) {
          return 'Ingresa un celular de 9 dígitos';
        }

        return null;
      },
    );
  }
}
