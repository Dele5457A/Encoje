import 'package:flutter/material.dart';

import '../logica/prenda_viewmodel.dart';
import '../modelos/prenda.dart';
import 'imagen_prenda.dart';

const _verde = Color(0xFF1B4D3E);
const _coral = Color(0xFFE07A5F);

class PantallaIntercambio extends StatefulWidget {
  final Prenda prenda;
  final PrendaViewModel vm;
  const PantallaIntercambio({
    super.key,
    required this.prenda,
    required this.vm,
  });

  @override
  State<PantallaIntercambio> createState() => _PantallaIntercambioState();
}

class _PantallaIntercambioState extends State<PantallaIntercambio> {
  final _nombreCtrl = TextEditingController();
  final _ofreceCtrl = TextEditingController();
  final _tallaCtrl = TextEditingController();
  final _mensajeCtrl = TextEditingController();

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _ofreceCtrl.dispose();
    _tallaCtrl.dispose();
    _mensajeCtrl.dispose();
    super.dispose();
  }

  Future<void> _confirmar() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    if (_nombreCtrl.text.trim().isEmpty || _ofreceCtrl.text.trim().isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Escribe tu nombre y qué prenda ofreces')),
      );
      return;
    }

    final nombre = _nombreCtrl.text.trim();
    final ofrece = _ofreceCtrl.text.trim();

    await widget.vm.intercambiar(widget.prenda);

    navigator.popUntil((ruta) => ruta.isFirst);
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _verde,
        content: Text(
          '¡Solicitud enviada! $nombre ofrece "$ofrece" por "${widget.prenda.nombre}"',
        ),
      ),
    );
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
    final prenda = widget.prenda;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Solicitar intercambio',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: _verde,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 72,
                      height: 72,
                      child: crearImagen(prenda.imagenUrl),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quieres',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          prenda.nombre,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Talla ${prenda.talla}  ·  ${prenda.ubicacion}',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Tu oferta',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nombreCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: _decoracion('Tu nombre', Icons.person),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _ofreceCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: _decoracion(
                '¿Qué prenda ofreces a cambio?',
                Icons.checkroom,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _tallaCtrl,
              decoration: _decoracion('Talla de tu prenda', Icons.straighten),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _mensajeCtrl,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: _decoracion('Mensaje (opcional)', Icons.chat_bubble),
            ),
            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _coral,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _confirmar,
                icon: const Icon(Icons.handshake),
                label: const Text(
                  'Confirmar intercambio',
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
