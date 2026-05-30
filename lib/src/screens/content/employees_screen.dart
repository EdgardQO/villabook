import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart'; // Para cargar archivos desde los assets
import 'package:villabook/src/theme/app_theme.dart';
import 'package:villabook/utils/app_colors.dart';
import 'package:villabook/utils/dimensions.dart';

class EmployeesScreen extends StatefulWidget {
  const EmployeesScreen({super.key});

  @override
  _EmployeesScreenState createState() => _EmployeesScreenState();
}

class _EmployeesScreenState extends State<EmployeesScreen> {
  List<dynamic> _employees = [];

  @override
  void initState() {
    super.initState();
    _fetchEmployees();
  }

  Future<void> _fetchEmployees() async {
    final String response = await rootBundle.loadString('assets/data/employees.json');
    final List<dynamic> data = json.decode(response);
    setState(() {
      _employees = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Empleados'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Center(
          child: _employees.isEmpty
              ? const CircularProgressIndicator()
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _employees.length,
                  itemBuilder: (context, index) {
                    final employee = _employees[index];
                    return SizedBox(
                      width: MediaQuery.of(context).size.width, // Ajusta el ancho para cada empleado
                      child: Stack(
                        children: [
                          Image.network(
                            employee['foto'],
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height * 0.7, // Reduce el tamaño de la imagen
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                  child: CircularProgressIndicator());
                            },
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    AppColors.onSecondary.withOpacity(1),
                                    Colors.transparent
                                  ],
                                  stops: const [0.0, 0.5],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: Dimensions.mediumPadding,
                            left: Dimensions.mediumPadding,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  employee["nombres"] + " " + employee["apellidos"],
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(color: AppColors.onPrimary),
                                ),
                                Text(employee["cargo"],
                                    style: const TextStyle(color: AppColors.onPrimary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
