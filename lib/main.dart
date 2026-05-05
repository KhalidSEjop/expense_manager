import 'package:expense_manager/screens/category_management_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:localstorage/localstorage.dart';
import 'providers/expense_provider.dart';
import 'screens/home_screen.dart';
import 'screens/tag_management_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();
  
  runApp( MyApp(localStorage: localStorage));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.localStorage});
  final LocalStorage localStorage;


  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers:[
        ChangeNotifierProvider(create: (_) => ExpenseProvider(localStorage)),
    ],

    child: MaterialApp(
      title: 'expense mangare',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/manage_categories': (context) => CategoryManagementScreen(),
        '/manage_tags': (context) => TagManagementScreen(),

      },
    ),
    );
        
      
    
  }
}