import 'package:document_scanner/utils/routers.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //final cameras = await availableCameras();
  runApp(
      MyApp(
          //cameras: cameras
      )
  );
}

class MyApp extends StatelessWidget {
  //final List<CameraDescription> cameras;
  const MyApp({
    super.key,
    //required this.cameras
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Document scan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purpleAccent),
      ),
      routerConfig: AppRouter().router,
      // AppRouter(cameras: cameras).router,
    );
  }
}
