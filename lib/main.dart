import 'package:flutter/material.dart';
import 'package:juavolt/storage/local_store.dart';
import 'package:juavolt/screens/app_shell.dart';
import 'package:juavolt/theme/app_theme.dart';
Future<void> main() async { WidgetsFlutterBinding.ensureInitialized(); final s=LocalStore(); await s.init(); runApp(JuaVoltApp(store:s)); }
class JuaVoltApp extends StatefulWidget { const JuaVoltApp({super.key,required this.store}); final LocalStore store; @override State<JuaVoltApp> createState()=>_JuaVoltAppState(); }
class _JuaVoltAppState extends State<JuaVoltApp> { AppThemeMode mode=AppThemeMode.obsidian; @override Widget build(BuildContext context)=>MaterialApp(title:'JuaVolt',debugShowCheckedModeBanner:false,theme:AppTheme.build(mode),home:AppShell(store:widget.store,themeMode:mode,onThemeChanged:(v)=>setState(()=>mode=v))); }
