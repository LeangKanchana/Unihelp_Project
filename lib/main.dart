import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/routes/app_pages.dart';
import 'package:unihlep_project/app/routes/app_routes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [DefaultMaterialLocalizations.delegate],
      initialRoute: AppRoutes.pwdReseted,
      getPages: AppPages.getPages,
    );
  }
}
