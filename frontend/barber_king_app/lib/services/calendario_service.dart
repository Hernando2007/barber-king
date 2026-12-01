import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/foundation.dart';
import 'package:timezone/timezone.dart' as tz;

/// Agrega un evento al calendario del dispositivo cuando se confirma una cita.
/// Pide el permiso la primera vez y no bloquea la reserva si el usuario lo niega.
class CalendarioService {
  final DeviceCalendarPlugin _plugin = DeviceCalendarPlugin();

  Future<bool> tienePermiso() async {
    try {
      final resultado = await _plugin.hasPermissions();
      return resultado.isSuccess;
    } catch (_) {
      return false;
    }
  }

  Future<bool> pedirPermiso() async {
    try {
      final resultado = await _plugin.requestPermissions();
      return resultado.isSuccess;
    } catch (e) {
      debugPrint('Calendario: error al pedir permiso: $e');
      return false;
    }
  }

  /// Crea un evento para la cita. Devuelve true si se agregó correctamente.
  Future<bool> agregarCita({
    required String titulo,
    required String descripcion,
    required DateTime inicio,
    required DateTime fin,
    String? ubicacion,
  }) async {
    try {
      if (!await tienePermiso()) {
        final ok = await pedirPermiso();
        if (!ok) return false;
      }

      final resultado = await _plugin.retrieveCalendars();
      if (!resultado.isSuccess || resultado.data == null || resultado.data!.isEmpty) {
        return false;
      }

      // Usar el calendario principal (el primero disponible).
      final calendario = resultado.data!.first;

      final evento = Event(
        calendario.id,
        title: titulo,
        description: descripcion,
        location: ubicacion,
        start: tz.TZDateTime(
          tz.getLocation('UTC'),
          inicio.year,
          inicio.month,
          inicio.day,
          inicio.hour,
          inicio.minute,
        ),
        end: tz.TZDateTime(
          tz.getLocation('UTC'),
          fin.year,
          fin.month,
          fin.day,
          fin.hour,
          fin.minute,
        ),
      );

      final creado = await _plugin.createOrUpdateEvent(evento);
      return creado?.isSuccess == true;
    } catch (e) {
      debugPrint('Calendario: error al agregar evento: $e');
      return false;
    }
  }
}
