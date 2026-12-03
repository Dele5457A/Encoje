import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

Widget crearImagen(String ruta) {
  const error = Center(child: Icon(Icons.broken_image, size: 50));

  // En web las fotos de la galería son URLs "blob:", así que van por network
  if (kIsWeb || ruta.startsWith('http') || ruta.startsWith('blob:')) {
    return Image.network(
      ruta,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, e, s) => error,
    );
  }
  return Image.file(
    File(ruta),
    width: double.infinity,
    fit: BoxFit.cover,
    errorBuilder: (context, e, s) => error,
  );
}
