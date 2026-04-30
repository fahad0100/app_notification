import 'package:get_it/get_it.dart';
import 'package:flutter_application_7/core/di/configure_dependencies.config.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_application_7/features/home/di/home_di.dart';
import 'package:flutter_application_7/features/login/di/login_di.dart';
import 'package:flutter_application_7/features/loading/di/loading_di.dart';

@InjectableInit(
  initializerName: 'init', 
  preferRelativeImports: true,
  asExtension: true, 
  generateForDir: ['lib/core'],
)

Future<void> configureDependencies() async {
  final getIt = GetIt.instance;
  getIt.init();
    configureHome(getIt);
    configureLogin(getIt);
    configureLoading(getIt);
}
