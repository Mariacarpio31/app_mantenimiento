import 'package:app_mantenimiento/core/errors/app_exception.dart';
import 'package:dio/dio.dart';

Future<T> llamarApi<T>(Future<T> Function() llamada) async {
  try {
    return await llamada();
  } on DioException catch (e) {
    throw traducirError(e);
  }
}

AppException traducirError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const AppException(
        'El servidor tardó demasiado en responder. Si hace rato que no se '
        'usa, puede estar despertando: intentálo de nuevo en un momento.',
      );
    case DioExceptionType.connectionError:
      return const AppException(
        'No pudimos conectar con el servidor. Revisa tu conexión.',
      );
    case DioExceptionType.badResponse:
      return _desdeRespuesta(e.response);
    case DioExceptionType.cancel:
      return const AppException('La operación se canceló.');
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return const AppException('Ocurrió un error inesperado');
  }
}

AppException _desdeRespuesta(Response<dynamic>? r) {
  final codigo = r?.statusCode;

  final texto = _mensajeDelServidor(r?.data);

  final mensaje = switch (codigo) {
    400 => texto ?? 'Hay datos inválidos. Revisa el formulario.',
    401 => 'Tu sesión venció. Inicia sesión de nuevo',
    403 => 'No tienes permiso para hacer esto.',
    404 => texto ?? 'No encontramos lo que buscabas.',
    409 => texto ?? 'La operación entra en conflicto con otros datos.',
    final c? when c >= 500 =>
      'El servidor tuvo un problema. Inténtalo más tarde.',
    _ => 'Ocurrió un error inesperado.',
  };
  return AppException(mensaje, statusCode: codigo);
}

String? _mensajeDelServidor(dynamic data) {
  if (data is Map && data['message'] != null) {
    final m = data['message'];
    return m is List ? m.join('. ') : m.toString();
  }
  return null;
}
