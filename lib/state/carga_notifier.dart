import 'package:app_mantenimiento/core/errors/app_exception.dart';
import 'package:flutter/foundation.dart';

enum EstadoCarga { cargando, datos, error }

abstract class CargaNotifier<T> extends ChangeNotifier {
  EstadoCarga _estadoCarga = EstadoCarga.cargando;
  List<T> _items = const [];
  String? _error;
  bool _disposed = false;

  EstadoCarga get estadoCarga => _estadoCarga;
  List<T> get items => _items;
  String? get error => _error;

  Future<List<T>> obtener();

  Future<void> cargar({bool silencioso = false}) async {
    if (!silencioso) {
      _estadoCarga = EstadoCarga.cargando;
      _error = null;
      notifyListeners();
    }
    try {
      _items = await obtener();
      _error = null;
      _estadoCarga = EstadoCarga.datos;
    } on AppException catch (e) {
      _error = e.message;
      _estadoCarga = EstadoCarga.error;
    } catch (_) {
      _error = 'Ocurrió un error inesperado.';
      _estadoCarga = EstadoCarga.error;
    }

    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
