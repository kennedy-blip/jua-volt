import 'dart:math' as math;
import 'package:juavolt/models/energy_models.dart';
class EnergyResult { const EnergyResult({required this.loadWatts,required this.surgeWatts,required this.solarWatts,required this.runtimeHours,required this.surgeExceeded,required this.usableBatteryWh,required this.solarDailyWh}); final double loadWatts,surgeWatts,solarWatts,runtimeHours,usableBatteryWh,solarDailyWh; final bool surgeExceeded; }
class EnergyEngine {
 static double clamp(double v,double a,double b)=>v.clamp(a,b).toDouble();
 static double solarDailyWh({required double arrayWatts,required double sunHours,required double weatherFactor,double efficiency=.82})=>(math.max(0.0,arrayWatts)*clamp(sunHours,0,14)*clamp(weatherFactor,0,1)*clamp(efficiency,0,1)).toDouble();
 static EnergyResult calculate({required List<ApplianceLoad> loads,required double batteryKwh,required double stateOfCharge,required double maxDepthOfDischarge,required double inverterEfficiency,required double solarArrayWatts,required double sunHours,required double weatherFactor,required double inverterContinuousWatts,double surgeHeadroomFactor=1.5}) {
 final active=loads.where((l)=>l.enabled); final w=active.fold<double>(0,(s,l)=>s+l.watts); final surge=active.fold<double>(0,(s,l)=>s+l.surgeWatts);
 final usable=(math.max(0.0,batteryKwh)*1000*clamp(stateOfCharge/100,0,1)*clamp(maxDepthOfDischarge,0,1)*clamp(inverterEfficiency,.1,1)).toDouble();
 final daily=solarDailyWh(arrayWatts:solarArrayWatts,sunHours:sunHours,weatherFactor:weatherFactor);
 return EnergyResult(loadWatts:w,surgeWatts:surge,solarWatts:solarArrayWatts*clamp(weatherFactor,0,1),runtimeHours:w<=0?double.infinity:usable/w,surgeExceeded:w>inverterContinuousWatts||surge>inverterContinuousWatts*surgeHeadroomFactor,usableBatteryWh:usable,solarDailyWh:daily);
 }
}
