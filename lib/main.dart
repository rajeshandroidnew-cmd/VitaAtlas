import 'package:material_ui/material_ui.dart';
import 'screens/home_shell.dart';
import 'state/atlas_controller.dart';
import 'theme/vita_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = AtlasController();
  await controller.loadPreferences();
  runApp(VitaAtlasApp(controller: controller));
}

class VitaAtlasApp extends StatelessWidget {
  const VitaAtlasApp({super.key, required this.controller});

  final AtlasController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'VitaAtlas — Human Organ Health Atlas',
          debugShowCheckedModeBanner: false,
          theme: VitaTheme.light(),
          darkTheme: VitaTheme.dark(),
          themeMode: controller.themeMode,
          home: HomeShell(controller: controller),
        );
      },
    );
  }
}
