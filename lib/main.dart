import 'package:flutter/material.dart';
import 'package:project_mvvm/util/routes/routes.dart';
import 'package:project_mvvm/util/routes/routes_name.dart';
import 'package:project_mvvm/view/auth_view_model.dart';
import 'package:project_mvvm/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthViewModel()),
          ChangeNotifierProvider(create: (_) => UserViewModel())
        ],
        child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: ThemeData(),
            initialRoute: RoutesName.splash,
            onGenerateRoute: Routes.generateRoutes));
  }
}
