import 'package:flutter/foundation.dart';

import '../datos/repositorio_prendas.dart';
import '../modelos/prenda.dart';

enum FiltroEstado { todas, disponibles, intercambiadas }

class PrendaViewModel extends ChangeNotifier {
  final RepositorioPrendas repositorio;
  List<Prenda> prendas = [];
  String filtroBusqueda = '';
  FiltroEstado filtroEstado = FiltroEstado.todas;

  PrendaViewModel(this.repositorio) {
    cargar();
  }

  Future<void> cargar() async {
    prendas = await repositorio.listar();
    notifyListeners();
  }

  void buscar(String texto) {
    filtroBusqueda = texto.toLowerCase().trim();
    notifyListeners();
  }

  void cambiarFiltro(FiltroEstado filtro) {
    filtroEstado = filtro;
    notifyListeners();
  }

  int get totalDisponibles => prendas.where((p) => p.estaDisponible).length;

  List<Prenda> get prendasFiltradas {
    return prendas.where((p) {
      final coincideTexto =
          filtroBusqueda.isEmpty ||
          p.nombre.toLowerCase().contains(filtroBusqueda) ||
          p.ubicacion.toLowerCase().contains(filtroBusqueda);

      final coincideEstado = switch (filtroEstado) {
        FiltroEstado.todas => true,
        FiltroEstado.disponibles => p.estaDisponible,
        FiltroEstado.intercambiadas => !p.estaDisponible,
      };

      return coincideTexto && coincideEstado;
    }).toList();
  }

  Future<void> agregarPrenda(Prenda prenda) async {
    await repositorio.agregar(prenda);
    await cargar();
  }

  Future<void> intercambiar(Prenda prenda) async {
    if (prenda.id != null) {
      await repositorio.actualizarEstado(prenda.id!, false);
      await cargar();
    }
  }
}
