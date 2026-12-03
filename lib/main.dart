import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'datos/base_datos.dart';
import 'datos/repositorio_prendas.dart';
import 'logica/prenda_viewmodel.dart';
import 'presentacion/pantalla_principal.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  } else if (Platform.isWindows || Platform.isLinux) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  final db = await BaseDatos.abrir();
  final repositorio = RepositorioPrendas(db);
  await repositorio.sembrarEjemplos();
  final vm = PrendaViewModel(repositorio);

  runApp(EcoCanjeApp(vm: vm));
}

class EcoCanjeApp extends StatelessWidget {
  final PrendaViewModel vm;
  const EcoCanjeApp({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoCanje',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B4D3E),
          primary: const Color(0xFF1B4D3E),
          secondary: const Color(0xFFE07A5F),
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F4EF),
        useMaterial3: true,
      ),
      home: PantallaPrincipal(vm: vm),
    );
  }
}
