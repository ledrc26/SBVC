/// Nombre de la clase: HomeScreen
/// Descripción de la clase: Pantalla principal que orquesta la navegación lateral (Drawer) y el contenido central (Mapa, Suscripción, Perfil). Escucha cambios de sesión de usuario.
/// Fecha de creación: 10/11/2025
/// Elaboró: Eduardo de Rosas Carlos
/// Fecha de liberación: 10/11/2025
/// Autorizó: Josué Sánchez Domínguez
/// Versión: 1.0
/// Fecha de mantenimiento:
/// Folio de mantenimiento:
/// Tipo de mantenimiento:
/// Descripción del mantenimiento:
/// Responsable:
/// Revisor:

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/features/home/business/blocs/home_bloc.dart';
import 'package:sbvc/features/home/business/events/home_event.dart';
import 'package:sbvc/features/home/business/states/home_state.dart';
import 'package:sbvc/features/map/presentation/screen/map_screen.dart';

class HomeScreen extends StatefulWidget 
{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState()
  {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> 
{
  final List<Widget> _pages = const <Widget>[
    MapScreen(),
  ];
  final List<String> _listTitles = const <String>[
    "Mapa"
  ];

  @override
  void initState() 
  {
    super.initState();
  }

  @override
  Widget build(BuildContext context) 
  {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, stateHome) {
        return Scaffold(
          appBar: AppBar(title: Text(_listTitles[stateHome.pageIndex])),
          body: _pages[stateHome.pageIndex],
          drawer: const _HomeDrawer(),
        );
      },
    );
  }
}

class _HomeDrawer extends StatelessWidget 
{
  const _HomeDrawer();

  @override
  Widget build(BuildContext context) 
  {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, homeState) 
      {
        return Drawer(
          backgroundColor: const Color(0xFFF2F2F2), 
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                const Divider(
                  indent: 13,
                  endIndent: 13,
                  thickness: 1,
                  color: Color(0xFF9E9E9E),
                ),
                
                // Título de Sección
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 10, 16, 0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Menú',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF9E9E9E),
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                
                // Lista de Opciones
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(top: 8),
                    children: [
                      // Opción 1: Mapa
                      _DrawerItem(
                        icon: Icons.map_rounded,
                        text: "Mapa",
                        isSelected: homeState.pageIndex == 0,
                        onTap: () 
                        {
                          context.read<HomeBloc>().add(
                            ChangeDrawerPageHome(pageIndex: 0),
                          );
                          Navigator.pop(context);
                        },
                      ),
                      
                      // Opción 2: Suscripción
                      _DrawerItem(
                        icon: Icons.workspace_premium,
                        text: "Suscripción",
                        isSelected: homeState.pageIndex == 1,
                        onTap: () 
                        {
                          context.read<HomeBloc>().add(
                            ChangeDrawerPageHome(pageIndex: 1),
                          );
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Image.asset('assets/logo_comidas_png_2.png', width: 20),
                      const SizedBox(width: 10),
                      const Text(
                        'SBVC',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DrawerItem extends StatelessWidget 
{
  final IconData icon;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) 
  {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? Colors.black : Colors.grey[700],
        ),
        title: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.black : Colors.grey[700],
          ),
        ),
        selected: isSelected,
        onTap: onTap,
      ),
    );
  }
}