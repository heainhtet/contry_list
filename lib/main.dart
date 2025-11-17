import 'package:countries_list/ui/page/detail_screen.dart';
import 'package:countries_list/ui/page/home.dart';
import 'package:countries_list/ui/widget/error_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, routeState) {
              return const Home();
            },
          ),
          GoRoute(path: '/name/:name',builder: (context, routeState) {
            String? name = routeState.pathParameters['name'] ?? "";
            return CountryDetailScreen(name: name);
          } ,)
        ],
        errorBuilder: (context, _){
          return Material(
            child: ErrorWidgets(errorMessage: "Invalid Route", tryAgain:(){
              context.go("/");
            } ),
          );
        }
      ),
    );
  }
}
