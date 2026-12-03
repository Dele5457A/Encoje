import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../logica/prenda_viewmodel.dart';
import '../modelos/prenda.dart';

const _verde = Color(0xFF1B4D3E);

class PantallaAgregar extends StatefulWidget {
  final PrendaViewModel vm;
  const PantallaAgregar({super.key, required this.vm});

  @override
  State<PantallaAgregar> createState() => _PantallaAgregarState();
}

class _PantallaAgregarState extends State<PantallaAgregar> {
  final _nombreCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _tallaCtrl = TextEditingController();
  final _ubicacionCtrl = TextEditingController();
  String? _imagenLocal;

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _descCtrl.dispose();
    _tallaCtrl.dispose();
    _ubicacionCtrl.dispose();
    super.dispose();
  }

  Future<void> _seleccionarImagen() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _imagenLocal = pickedFile.path;
      });
    }
  }

  ImageProvider _proveedorImagen() {
    if (kIsWeb) return NetworkImage(_imagenLocal!);
    return FileImage(File(_imagenLocal!));
  }

  Future<void> _publicar() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    if (_nombreCtrl.text.trim().isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Ponle un nombre a la prenda')),
      );
      return;
    }
    if (_ubicacionCtrl.text.trim().isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Indica dónde está la prenda')),
      );
      return;
    }

    final nueva = Prenda(
      nombre: _nombreCtrl.text.trim(),
      descripcion: _descCtrl.text.trim().isEmpty
          ? 'Sin descripción.'
          : _descCtrl.text.trim(),
      talla: _tallaCtrl.text.trim().isEmpty ? 'N/A' : _tallaCtrl.text.trim(),
      ubicacion: _ubicacionCtrl.text.trim(),
      imagenUrl: _imagenLocal ?? 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?q=80&w=500',
    );
    await widget.vm.agregarPrenda(nueva);
    navigator.pop();
  }

  InputDecoration _decoracion(String label, IconData icono) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icono, color: _verde),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _verde, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ofrecer prenda',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: _verde,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: _seleccionarImagen,
              child: Container(
                height: 190,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _verde.withValues(alpha: 0.35),
                    width: 1.5,
                  ),
                  image: _imagenLocal != null
                      ? DecorationImage(
                          image: _proveedorImagen(),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _imagenLocal == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: _verde.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add_a_photo,
                              size: 32,
                              color: _verde,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Toca para subir una foto',
                            style: TextStyle(
                              color: _verde,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nombreCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: _decoracion('Nombre de la prenda', Icons.checkroom),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _tallaCtrl,
              decoration: _decoracion('Talla (Ej. M, S, 32)', Icons.straighten),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _ubicacionCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: _decoracion(
                'Ubicación (Ej. Centro, Celaya)',
                Icons.location_on,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _descCtrl,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: _decoracion(
                'Descripción o motivo del cambio',
                Icons.notes,
              ),
            ),
            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _verde,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _publicar,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text(
                  'Publicar prenda',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
