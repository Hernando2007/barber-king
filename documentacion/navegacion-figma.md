# Navegación de Barber King (referencia para Figma)

Documento de referencia para anotar en Figma la función de cada botón.
Cada entrada indica la pantalla, el botón y la navegación o acción que dispara.

## Acceso

| Pantalla | Botón | Navegación / Acción |
| --- | --- | --- |
| Splash | (automático) | Si hay sesión guardada → Inicio del rol; si no → Iniciar sesión |
| Iniciar sesión | Iniciar sesión | Valida credenciales → Panel del rol |
| Iniciar sesión | ¿Olvidaste tu contraseña? | → Recuperar contraseña |
| Iniciar sesión | Crear cuenta | → Crear cuenta |
| Iniciar sesión | Continuar con Google | Login con Google → Panel del rol |
| Iniciar sesión | Ya tengo una cuenta | → Iniciar sesión |
| Crear cuenta (cliente) | CREAR CUENTA | Crea cuenta → Inicio del cliente |
| Crear cuenta (barbero) | REGISTRARME COMO BARBERO | Crea cuenta → Inicio del barbero |
| Recuperar contraseña | ENVIAR CÓDIGO | Envía código al correo |
| Recuperar contraseña | Ya tengo un código | → Restablecer contraseña |
| Restablecer contraseña | CAMBIAR CONTRASEÑA | Actualiza contraseña → Iniciar sesión |

## Cliente

| Pantalla | Botón | Navegación / Acción |
| --- | --- | --- |
| Inicio del cliente | Icono de perfil | → Mi perfil |
| Inicio del cliente | Icono de salir | Cierra sesión → Iniciar sesión |
| Inicio del cliente | Ver mis citas | → Mis citas |
| Inicio del cliente | Tarjeta Servicios | → Catálogo de servicios |
| Inicio del cliente | Tarjeta Mi perfil | → Mi perfil |
| Inicio del cliente | Asesor de estilo con IA | → Chat con IA |
| Inicio del cliente | Botón flotante Reservar | → Reservar cita |
| Inicio del cliente | Barra: Inicio | → Inicio del cliente |
| Inicio del cliente | Barra: Citas | → Mis citas |
| Inicio del cliente | Barra: Barberos | → Buscar barberos |
| Buscar barberos | Tarjeta del barbero | → Perfil público del barbero |
| Buscar barberos | Reservar (en tarjeta) | → Reservar cita (con barbero elegido) |
| Buscar barberos | Cerca de mí | Filtra barberos a menos de 15 km |
| Buscar barberos | Buscador | Filtra por nombre o zona |
| Perfil público del barbero | Reservar cita | → Reservar cita (con barbero elegido) |
| Perfil público del barbero | Ubicación | → Mapa con la ubicación del barbero |
| Perfil público del barbero | Calificar mi cita | → Calificar (solo si hay cita completada) |
| Perfil público del barbero | Ver las N reseñas | → Lista completa de reseñas |
| Ver ubicación del barbero | Actualizar | Recarga la ubicación publicada |
| Mis citas | Filtrar (Todas/Pendiente/Confirmada/Completada/Cancelada) | Filtra la lista |
| Mis citas | Reprogramar | → Reservar (mismo barbero y servicio) |
| Mis citas | Cancelar | Cancela la cita (pide confirmación) |
| Mis citas | Calificar | → Calificar cita (solo completadas) |
| Mis citas | Botón flotante Nueva cita | → Reservar cita |
| Reservar cita | CONFIRMAR RESERVA | Crea la cita → Mis citas |
| Reservar cita | Elegir fecha | Abre el calendario |
| Reservar cita | Chip de hora | Selecciona la hora |
| Catálogo de servicios | Buscador | Filtra por nombre |
| Catálogo de servicios | Reservar este servicio | → Reservar cita (con servicio elegido) |
| Asesor de estilo con IA | Nueva conversación | Limpia el historial |
| Asesor de estilo con IA | Sugerencias | Envía la sugerencia tal cual |
| Asesor de estilo con IA | Cámara | Abre galería/cámara para analizar foto |
| Asesor de estilo con IA | Enviar | Envía la pregunta al asistente |
| Mi perfil (cliente) | Cámara sobre avatar | Cambia la foto de perfil |
| Mi perfil (cliente) | Editar | Abre hoja para corregir datos |
| Mi perfil (cliente) | Contraseña | Abre cambio de contraseña |
| Mi perfil (cliente) | CERRAR SESIÓN | Cierra sesión → Iniciar sesión |

## Barbero

| Pantalla | Botón | Navegación / Acción |
| --- | --- | --- |
| Panel del barbero | Icono de perfil | → Perfil profesional |
| Panel del barbero | Icono de salir | Cierra sesión → Iniciar sesión |
| Panel del barbero | Gestionar (Agenda de hoy) | → Agenda del día |
| Panel del barbero | Interruptor de ubicación | Comparte el punto en tiempo real |
| Panel del barbero | Servicios que atiendo | → Servicios que atiendo |
| Panel del barbero | Mis fotos | → Mis fotos (portafolio) |
| Panel del barbero | Mi perfil | → Perfil profesional |
| Panel del barbero | Asesor IA | → Chat con IA |
| Panel del barbero | Barra: Inicio | → Panel del barbero |
| Panel del barbero | Barra: Agenda | → Agenda del día |
| Panel del barbero | Barra: Horarios | → Mis horarios |
| Agenda del día | Actualizar | Recarga la agenda |
| Agenda del día | Calendario | Salta a cualquier fecha |
| Agenda del día | Flechas semana | Mueve la semana |
| Agenda del día | Hoy | Vuelve al día actual |
| Agenda del día | Ocultar cerradas | Esconde completadas y canceladas |
| Agenda del día | Tarjeta de cita | Abre el detalle de la cita |
| Agenda del día | Confirmar (en cita pendiente) | Pasa la cita a Confirmada |
| Agenda del día | Completar | Cierra la cita (habilita calificación) |
| Agenda del día | Menú de cita | Cancelar o reabrir cita |
| Mis horarios | + / Agregar jornada | → Crear jornada |
| Mis horarios | Menú de tarjeta | Editar, activar, desactivar o eliminar |
| Crear jornada | Crear jornada | Guarda la jornada |
| Crear jornada | Cancelar | Cierra sin guardar |
| Servicios que atiendo | Interruptor | Activa/desactiva el servicio |
| Servicios que atiendo | GUARDAR SERVICIOS | Aplica los cambios |
| Mis fotos | AGREGAR FOTOS | Abre la galería (hasta 6) |
| Mis fotos | Papelera (por foto) | Borra la foto del portafolio |
| Mis fotos | PUBLICAR FOTOS | Sube las fotos pendientes |
| Mis fotos | Descartar selección | Quita las pendientes sin subir |
| Perfil profesional | Cámara sobre avatar | Cambia la foto de perfil |
| Perfil profesional | Editar | Abre hoja con datos personales y profesionales |
| Perfil profesional | Contraseña | Abre cambio de contraseña |
| Perfil profesional | Compartir ubicación actual | Publica el punto en este momento |
| Perfil profesional | Subir otro documento | Reemplaza el diploma y lo envía a revisión |
| Perfil profesional | CERRAR SESIÓN | Cierra sesión → Iniciar sesión |

## Administrador

| Pantalla | Botón | Navegación / Acción |
| --- | --- | --- |
| Panel del administrador | Icono de perfil | → Datos del administrador |
| Panel del administrador | Icono de salir | Cierra sesión → Iniciar sesión |
| Panel del administrador | Indicador Usuarios | → Gestión de usuarios |
| Panel del administrador | Indicador Barberos | → Equipo profesional |
| Panel del administrador | Indicador Servicios | → Catálogo de servicios |
| Panel del administrador | Indicador Citas | → Agenda general |
| Panel del administrador | Verificar barberos | → Revisión de diplomas |
| Panel del administrador | Ver todas (citas) | → Agenda general |
| Gestión de usuarios | Buscador | Filtra por nombre o correo |
| Gestión de usuarios | Filtro (Todos/Clientes/Barberos/Admins) | Filtra por rol |
| Gestión de usuarios | Menú de tarjeta | Editar o Eliminar usuario |
| Gestión de usuarios | Botón flotante Nuevo usuario | → Crear/editar usuario |
| Crear/editar usuario | Guardar | Crea o actualiza el usuario |
| Catálogo de servicios (admin) | Nuevo servicio | → Crear/editar servicio |
| Catálogo de servicios (admin) | Menú de tarjeta | Editar o eliminar servicio |
| Verificar barberos | Aprobar | Aprueba el diploma |
| Verificar barberos | Rechazar | Rechaza el diploma |

## Legal y ayuda

| Pantalla | Botón | Navegación / Acción |
| --- | --- | --- |
| Mi perfil | Manual de usuario | → Manual de usuario |
| Mi perfil | Política de privacidad | → Política de privacidad (web) |
| Mi perfil | Términos y condiciones | → Términos y condiciones |
| Login | Manual de usuario | → Manual de usuario |
| Login | (política en registro) | → Política de privacidad |
