import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:juavolt/models/energy_models.dart';
class LocalStore {
 SharedPreferences? p; Future<void> init() async {p=await SharedPreferences.getInstance();} bool get ready=>p!=null;
 Future<void> saveReadings(List<BatteryReading> x) async {await p?.setString('readings',jsonEncode(x.map((e)=>e.toJson()).toList()));}
 List<BatteryReading> loadReadings(){try{return (jsonDecode(p?.getString('readings')??'[]') as List).map((e)=>BatteryReading.fromJson(Map<String,dynamic>.from(e as Map))).toList();}catch(_){return [];}}
 Future<void> saveMeters(List<PaygMeter> x) async {await p?.setString('meters',jsonEncode(x.map((e)=>e.toJson()).toList()));}
 List<PaygMeter> loadMeters(){try{return (jsonDecode(p?.getString('meters')??'[]') as List).map((e)=>PaygMeter.fromJson(Map<String,dynamic>.from(e as Map))).toList();}catch(_){return [];}}
 Future<void> saveLoads(List<ApplianceLoad> x) async {await p?.setString('loads',jsonEncode(x.map((e)=>e.toJson()).toList()));}
 Map<String,bool> loadStates(){try{final m=jsonDecode(p?.getString('loads')??'{}') as Map;return m.map((k,v)=>MapEntry(k.toString(),(v as Map)['enabled'] as bool));}catch(_){return {};}}
}
