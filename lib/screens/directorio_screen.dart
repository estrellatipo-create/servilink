
import 'package:flutter/material.dart';
import '../models/trabajador.dart';
import '../services/database_service.dart';
import 'registro_trabajador_screen.dart';
import 'detalle_trabajador_screen.dart';

class DirectorioScreen extends StatefulWidget {
  const DirectorioScreen({super.key});

  @override
  State<DirectorioScreen> createState() => _DirectorioScreenState();
}

class _DirectorioScreenState extends State<DirectorioScreen> {
  List<Trabajador> trabajadores = [];
  List<Trabajador> filtrados = [];
  bool cargando = true;

  final buscarController = TextEditingController();

  @override
  void initState() {
    super.initState();
    cargarTrabajadores();
    buscarController.addListener(filtrarTrabajadores);
  }

  Future<void> cargarTrabajadores() async {
    setState(() {
      cargando = true;
    });

    try {
      trabajadores =
          await DatabaseService.instance.obtenerTrabajadores();
      filtrarTrabajadores();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cargar: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    }
  }

  void filtrarTrabajadores() {
    final consulta = buscarController.text.toLowerCase();

    setState(() {
      filtrados = trabajadores.where((trabajador) {
        return trabajador.nombre.toLowerCase().contains(consulta) ||
            trabajador.especialidad.toLowerCase().contains(consulta);
      }).toList();
    });
  }

  Future<void> abrirRegistro() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RegistroTrabajadorScreen(),
      ),
    );

    if (resultado != null) {
      await cargarTrabajadores();
    }
  }

  @override
  void dispose() {
    buscarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Directorio de servicios'),
        backgroundColor: const Color(0xFF1769AA),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: abrirRegistro,
        icon: const Icon(Icons.add),
        label: const Text('Registrar trabajador'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: buscarController,
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o especialidad',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: buscarController.clear,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          Expanded(
            child: cargando
                ? const Center(child: CircularProgressIndicator())
                : filtrados.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(25),
                          child: Text(
                            'No hay trabajadores registrados.\n'
                            'Puedes agregar el primero.',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: cargarTrabajadores,
                        child: ListView.builder(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 90,
                          ),
                          itemCount: filtrados.length,
                          itemBuilder: (context, index) {
                            final trabajador = filtrados[index];

                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: ListTile(
                                leading: const CircleAvatar(
                                  child: Icon(Icons.person),
                                ),
                                title: Text(trabajador.nombre),
                                subtitle: Text(
                                  '${trabajador.especialidad}\n'
                                  '${trabajador.direccion}',
                                ),
                                isThreeLine: true,
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                ),
                                onTap: () async {
                                  final resultado = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          DetalleTrabajadorScreen(
                                        trabajador: trabajador,
                                      ),
                                    ),
                                  );

                                  if (resultado != null) {
                                    await cargarTrabajadores();
                                  }
                                },
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
