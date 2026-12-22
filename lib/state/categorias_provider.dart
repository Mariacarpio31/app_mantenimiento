import 'package:app_mantenimiento/data/models/categoria.dart';
import 'package:app_mantenimiento/data/repositories/categorias_repository.dart';
import 'package:app_mantenimiento/state/carga_notifier.dart';

class CategoriasProvider extends CargaNotifier<Categoria> {
  CategoriasProvider(this._repo);

  final CategoriasRepository _repo;

  @override
  Future<List<Categoria>> obtener() => _repo.listar();

  Categoria? porId(int? id) {
    for (final c in items) {
      if (c.id == id) return c;
    }
    return null;
  }

  Future<void> crear({required String nombre, String? descripcion}) async {
    await _repo.crear(nombre: nombre, descripcion: descripcion);
    await cargar(silencioso: true);
  }

  Future<void> actualizar(
    int id, {
    required String nombre,
    String? descripcion,
  }) async {
    await _repo.actualizar(id, nombre: nombre, descripcion: descripcion);
    await cargar(silencioso: true);
  }

  Future<void> eliminar(int id) async {
    await _repo.eliminar(id);
    await cargar(silencioso: true);
  }
}
