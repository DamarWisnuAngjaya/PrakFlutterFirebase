import 'package:flutter_bloc/flutter_bloc.dart';
import 'temperature_event.dart';
import 'temperature_state.dart';

class TemperatureBloc
    extends Bloc<TemperatureEvent, TemperatureState> {
  TemperatureBloc() : super(TemperatureInitial()) {
    on<ConvertTemperature>((event, emit) {
      double c = 0;
      double f = 0;
      double k = 0;
      double r = 0;

      if (event.unit == "Celsius") {
        c = event.input;
        f = (9 / 5 * c) + 32;
        k = c + 273.15;
        r = 4 / 5 * c;
      } else if (event.unit == "Fahrenheit") {
        f = event.input;
        c = (f - 32) * 5 / 9;
        k = c + 273.15;
        r = 4 / 5 * c;
      } else if (event.unit == "Kelvin") {
        k = event.input;
        c = k - 273.15;
        f = (9 / 5 * c) + 32;
        r = 4 / 5 * c;
      } else if (event.unit == "Reaumur") {
        r = event.input;
        c = 5 / 4 * r;
        f = (9 / 5 * c) + 32;
        k = c + 273.15;
      }

      emit(
        TemperatureLoaded(
          c: c,
          f: f,
          k: k,
          r: r,
        ),
      );
    });
  }
}