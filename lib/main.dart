import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/habits_provider.dart';
import 'providers/goals_provider.dart';
import 'providers/journal_provider.dart';
import 'providers/meditation_provider.dart';
import 'providers/food_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ArisePlusApp());
}

class ArisePlusApp extends StatelessWidget {
  const ArisePlusApp({super.key});
  @override Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create:(_)=>AuthProvider()..init()),
        ChangeNotifierProvider(create:(_)=>HabitsProvider()..loadData()),
        ChangeNotifierProvider(create:(_)=>GoalsProvider()..loadData()),
        ChangeNotifierProvider(create:(_)=>JournalProvider()..loadData()),
        ChangeNotifierProvider(create:(_)=>MeditationProvider()),
        ChangeNotifierProvider(create:(_)=>FoodProvider()..loadData()),
      ],
      child: MaterialApp(
        title:'ArisePlus',
        debugShowCheckedModeBanner:false,
        theme:AppTheme.darkTheme,
        home: const _Splash(),
      ),
    );
  }
}

class _Splash extends StatefulWidget {
  const _Splash();
  @override State<_Splash> createState() => _SplashState();
}

class _SplashState extends State<_Splash> {
  @override void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds:1500), _navigate);
  }
  void _navigate() {
    final auth = context.read<AuthProvider>();
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder:(_) => auth.isLoggedIn ? const HomeScreen() : const LoginScreen()));
  }
  @override Widget build(BuildContext context) => Scaffold(
    body:Center(child:Column(mainAxisAlignment:MainAxisAlignment.center, children:[
      Container(width:80, height:80,
        decoration:BoxDecoration(color:AppTheme.primary.withValues(alpha: 0.15),
            shape:BoxShape.circle, border:Border.all(color:AppTheme.primary.withValues(alpha: 0.4))),
        child:const Center(child:Text('âœ¨', style:TextStyle(fontSize:36)))),
      const SizedBox(height:16),
      const Text('ArisePlus', style:TextStyle(color:Colors.white, fontSize:30, fontWeight:FontWeight.w700, letterSpacing:-1)),
      const SizedBox(height:8),
      const Text('Tu app de bienestar personal', style:TextStyle(color:AppTheme.textSecondary, fontSize:14)),
      const SizedBox(height:40),
      const CircularProgressIndicator(color:AppTheme.primary, strokeWidth:2),
    ])),
  );
}



