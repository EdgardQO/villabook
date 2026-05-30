import 'package:flutter/material.dart';
import 'package:villabook/src/screens/content/suppliers_screen.dart';
import 'package:villabook/src/screens/content/employees_screen.dart';
import 'package:villabook/src/screens/content/store_screen.dart';
import 'package:villabook/src/screens/home_screen.dart';
import 'package:villabook/src/screens/login_screen.dart';
import 'package:villabook/utils/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SharedPreferences>(
      future: SharedPreferences.getInstance(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error al cargar los datos'));
        }

        final prefs = snapshot.data;
        final nombreCompleto = prefs?.getString('nombre_completo') ?? 'Usuario no logeado';
        final fotoUrl = prefs?.getString('foto') ?? 'assets/images/nologeado.png';

        return Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(fotoUrl),
                    ),
                    SizedBox(height: 10),
                    Text(
                      nombreCompleto,
                      style: TextStyle(color: Colors.white),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
                      },
                      child: Text(
                        "Inicia sesión o crea una cuenta",
                        style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.people),
                title: const Text("Sucursales"),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SuppliersScreen()),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.store),
                title: const Text("Empleados"),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const EmployeesScreen()),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.store),
                title: const Text("Libros por categoría"),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StoreScreen()),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.exit_to_app),
                title: const Text("Salir"),
                onTap: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.clear();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
