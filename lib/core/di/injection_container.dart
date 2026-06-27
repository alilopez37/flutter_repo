import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../../features/jsonplaceholder/di/injection_jsonplaceholder.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(() => http.Client());

  // Features
  initJsonPlaceholder();
  // initClases();
  // initPerfil();
}

