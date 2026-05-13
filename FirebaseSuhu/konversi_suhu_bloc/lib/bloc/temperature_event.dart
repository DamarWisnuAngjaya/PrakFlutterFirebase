abstract class TemperatureEvent {}

class ConvertTemperature extends TemperatureEvent {
  final double input;
  final String unit;

  ConvertTemperature({
    required this.input,
    required this.unit,
  });
}