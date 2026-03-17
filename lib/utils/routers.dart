import 'package:document_scanner/presentation/pages/home_page/pdf_view_page.dart';
import 'package:document_scanner/presentation/pages/home_page/home_page.dart';
import 'package:go_router/go_router.dart';


class AppRouter {

  late final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: '/',
        builder: (context, state) => HomePage(),
      ),
    ],
  );
}