import 'package:flutter_test/flutter_test.dart';
import 'package:juavolt/models/energy_models.dart';
import 'package:juavolt/physics/energy_engine.dart';

void main() {
  test('solar estimate applies weather and efficiency', () {
    expect(
      EnergyEngine.solarDailyWh(
        arrayWatts: 1000,
        sunHours: 5,
        weatherFactor: .5,
      ),
      closeTo(2050, .01),
    );
  });

  test('runtime is derived from usable battery energy', () {
    final load = ApplianceLoad(
      id: 'lamp',
      name: 'Lamp',
      watts: 100,
      surgeWatts: 120,
      tier: LoadTier.essential,
      enabled: true,
    );
    final result = EnergyEngine.calculate(
      loads: [load],
      batteryKwh: 2,
      stateOfCharge: 100,
      maxDepthOfDischarge: .8,
      inverterEfficiency: 1,
      solarArrayWatts: 0,
      sunHours: 0,
      weatherFactor: 0,
      inverterContinuousWatts: 1000,
    );
    expect(result.runtimeHours, 16);
  });

  test('zero load returns infinite runtime', () {
    final result = EnergyEngine.calculate(
      loads: [],
      batteryKwh: 2,
      stateOfCharge: 100,
      maxDepthOfDischarge: .8,
      inverterEfficiency: 1,
      solarArrayWatts: 0,
      sunHours: 0,
      weatherFactor: 0,
      inverterContinuousWatts: 1000,
    );
    expect(result.runtimeHours.isInfinite, isTrue);
  });
}
