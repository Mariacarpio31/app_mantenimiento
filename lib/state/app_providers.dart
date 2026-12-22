import 'package:app_mantenimiento/core/network/api_client.dart';
import 'package:app_mantenimiento/core/network/api_config.dart';
import 'package:app_mantenimiento/data/mock/demo_settings.dart';
import 'package:app_mantenimiento/data/repositories/categorias_repository.dart';
import 'package:app_mantenimiento/data/repositories/equipos_repository.dart';
import 'package:app_mantenimiento/data/repositories/mantenimientos_repository.dart';
import 'package:app_mantenimiento/state/categorias_provider.dart';
import 'package:app_mantenimiento/state/equipos_provider.dart';
import 'package:app_mantenimiento/state/mantenimientos_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class AppProviders extends StatelessWidget {
  const AppProviders({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DemoSettings()),
        Provider<Dio>(create: (_) => crearDio(), dispose: (_, d) => d.close(),),
        Provider<EquiposRepository>(
          create: (c) => MockEquiposRepository(c.read<DemoSettings>()),
        ),
        Provider<MantenimientosRepository>(
          create: (c) => MockMantenimientosRepository(c.read<DemoSettings>()),
        ),
        Provider<CategoriasRepository>(
          create: (c) => ApiConfig.usarApi ?
                         ApiCategoriasRepository(c.read<Dio>()) :
                         MockCategoriasRepository(c.read<DemoSettings>()),
        ),
        ChangeNotifierProvider(
          create: (c) => EquiposProvider(c.read<EquiposRepository>())..cargar(),
        ),
        ChangeNotifierProvider(
          create: (c) => CategoriasProvider(c.read<CategoriasRepository>())..cargar()
        ),
        ChangeNotifierProvider(
          create: (c) => MantenimientosProvider(c.read<MantenimientosRepository>())..cargar()
        )
      ],
      child: child,
    );
  }
}
