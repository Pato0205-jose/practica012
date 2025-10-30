import 'package:practica_10/app/app.dart';
import 'package:practica_10/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
