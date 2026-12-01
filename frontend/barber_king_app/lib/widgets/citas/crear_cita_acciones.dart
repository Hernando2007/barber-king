part of '../../screens/citas/crear_cita_screen.dart';

extension _CrearCitaAcciones on _CrearCitaScreenState {
  Future<void> _consultarDisponibilidad() async {
    final servicioId = _servicioId;
    final barberoId = _barberoId;

    if (servicioId == null || barberoId == null) {
      // ignore: invalid_use_of_protected_member
      setState(() {
        _horarios = [];
        _hora = null;
      });
      return;
    }

    // ignore: invalid_use_of_protected_member
    setState(() {
      _consultando = true;
      _hora = null;
    });

    final data = await _disponibilidad.consultarDisponibilidad(
      barberoId: barberoId,
      servicioId: servicioId,
      fecha: _fechaIso,
    );

    if (!mounted) return;

    // ignore: invalid_use_of_protected_member
    setState(() {
      _horarios = data
          .map((item) => item.toString())
          .where((item) => item.isNotEmpty)
          .toList();
      _consultando = false;
    });
  }

  Future<void> _elegirFecha() async {
    final value = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );

    if (value == null) return;

    // ignore: invalid_use_of_protected_member
    setState(() => _fecha = value);
    await _consultarDisponibilidad();
  }

  Future<void> _reservar() async {
    if (_servicioId == null || _barberoId == null) {
      showAppSnack(context, 'Selecciona servicio y barbero.', error: true);
      return;
    }

    if (_hora == null) {
      showAppSnack(context, 'Selecciona un horario disponible.', error: true);
      return;
    }

    if (horaYaPaso(_fecha, _hora!)) {
      // ignore: invalid_use_of_protected_member
      setState(() => _hora = null);
      showAppSnack(
        context,
        'Esa hora ya pasó. Elige una hora futura.',
        error: true,
      );
      return;
    }

    // ignore: invalid_use_of_protected_member
    setState(() => _creando = true);

    final respuesta = await _citas.crearCita(
      barberoId: _barberoId!,
      servicioId: _servicioId!,
      fecha: _fechaIso,
      hora: _hora!,
    );

    if (!mounted) return;

    // ignore: invalid_use_of_protected_member
    setState(() => _creando = false);

    showAppSnack(
      context,
      respuesta['message']?.toString() ?? 'Reserva procesada.',
      error: respuesta['success'] != true,
    );

    if (respuesta['success'] == true) {
      // Agrega la cita al calendario del dispositivo (no bloquea la reserva).
      await _agregarAlCalendario();
      if (!mounted) return;
      Navigator.pop(context, true);
    }
  }

  Future<void> _agregarAlCalendario() async {
    final servicio = _servicioSeleccionado;
    if (servicio == null) return;

    final barbero = _listaBarberos.firstWhere(
      (b) => b['id'] == _barberoId,
      orElse: () => <String, dynamic>{},
    );

    final usuario = barbero['usuarios'];
    final nombreBarbero = usuario is Map
        ? '${usuario['nombres'] ?? ''} ${usuario['apellidos'] ?? ''}'.trim()
        : 'Barbero';

    final nombreServicio = (servicio['nombre'] ?? 'Servicio').toString();
    final duracion = int.tryParse('${servicio['duracion'] ?? 30}') ?? 30;
    final precio = servicio['precio'];

    final partesHora = _hora!.split(':');
    final hora = int.tryParse(partesHora.isNotEmpty ? partesHora[0] : '0') ?? 0;
    final minuto = int.tryParse(partesHora.length > 1 ? partesHora[1] : '0') ?? 0;
    final inicio = DateTime(
      _fecha.year,
      _fecha.month,
      _fecha.day,
      hora,
      minuto,
    );
    final fin = inicio.add(Duration(minutes: duracion));

    final titulo = 'Cita: $nombreServicio con $nombreBarbero';
    final descripcion = 'Servicio: $nombreServicio\n'
        'Barbero: $nombreBarbero\n'
        'Duración: $duracion min\n'
        'Precio: $precio\n'
        'Cita confirmada en Barber King.';

    try {
      final ok = await CalendarioService().agregarCita(
        titulo: titulo,
        descripcion: descripcion,
        inicio: inicio,
        fin: fin,
      );
      if (ok && mounted) {
        showAppSnack(context, 'Cita agregada al calendario.');
      }
    } catch (_) {
      // No bloquea la reserva si falla el calendario.
    }
  }
}
