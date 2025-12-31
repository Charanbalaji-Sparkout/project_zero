import 'package:go_router/go_router.dart';
import 'package:nutrition_app/screens/home/UI/home_screen.dart';

final GoRouter router=GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context,state)=> const HomeScreen())
  ]);

