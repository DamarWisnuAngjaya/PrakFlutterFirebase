abstract class TemperatureState {}

class TemperatureInitial extends TemperatureState {}

class TemperatureLoaded extends TemperatureState {
  final double c;
  final double f;
  final double k;
  final double r;

  TemperatureLoaded({
    required this.c,
    required this.f,
    required this.k,
    required this.r,
  });
}