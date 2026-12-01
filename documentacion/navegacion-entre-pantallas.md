# Navegación entre pantallas — Barber King

Mapa completo de la navegación de la aplicación. Cada flecha indica una transición entre pantallas.

## Flujo general

```mermaid
flowchart TD
    Splash -->|sin sesión| Login
    Splash -->|con sesión| Home

    Login -->|Iniciar sesión| Home
    Login -->|Crear cuenta| Register
    Login -->|¿Olvidaste contraseña?| ForgotPassword
    Login -->|Continuar con Google| Home

    Register -->|CREAR CUENTA cliente| HomeCliente
    Register -->|REGISTRARME COMO BARBERO| HomeBarbero
    Register -->|Ya tengo una cuenta| Login

    ForgotPassword -->|ENVIAR CÓDIGO| ResetPassword
    ResetPassword -->|CAMBIAR CONTRASEÑA| Login

    Home -->|rol Cliente| HomeCliente
    Home -->|rol Barbero| HomeBarbero
    Home -->|rol Admin| HomeAdmin
```

## Cliente

```mermaid
flowchart TD
    HomeCliente[Inicio del cliente]
    HomeCliente -->|Icono perfil| PerfilCliente[Mi perfil]
    HomeCliente -->|Icono salir| Login
    HomeCliente -->|Ver mis citas| Citas[Mis citas]
    HomeCliente -->|Tarjeta Servicios| Servicios[Catálogo de servicios]
    HomeCliente -->|Tarjeta Mi perfil| PerfilCliente
    HomeCliente -->|Asesor de estilo IA| ChatIA[Asesor de estilo con IA]
    HomeCliente -->|Botón flotante Reservar| Reservar[Reservar cita]
    HomeCliente -->|Barra: Inicio| HomeCliente
    HomeCliente -->|Barra: Citas| Citas
    HomeCliente -->|Barra: Barberos| Barberos[Buscar barberos]

    Barberos -->|Tarjeta barbero| PerfilBarbero[Perfil público del barbero]
    Barberos -->|Reservar en tarjeta| Reservar
    PerfilBarbero -->|Reservar cita| Reservar
    PerfilBarbero -->|Ubicación| MapaBarbero[Ver ubicación del barbero]
    PerfilBarbero -->|Calificar mi cita| Calificar[Calificar cita]
    PerfilBarbero -->|Ver reseñas| Resenas[Lista de reseñas]

    Reservar -->|CONFIRMAR RESERVA| Citas
    Reservar -->|Elegir fecha| DatePicker[Calendario]
    Reservar -->|Chip de hora| Reservar

    Citas -->|Reprogramar| Reservar
    Citas -->|Cancelar| Citas
    Citas -->|Calificar| Calificar
    Citas -->|Botón flotante Nueva cita| Reservar

    Servicios -->|Reservar este servicio| Reservar
    Servicios -->|Buscador| Servicios

    ChatIA -->|Nueva conversación| ChatIA
    ChatIA -->|Sugerencias| ChatIA
    ChatIA -->|Cámara| ChatIA
    ChatIA -->|Enviar| ChatIA

    PerfilCliente -->|Cámara avatar| PerfilCliente
    PerfilCliente -->|Editar| PerfilCliente
    PerfilCliente -->|Contraseña| CambiarPass[Cambiar contraseña]
    PerfilCliente -->|CERRAR SESIÓN| Login
    PerfilCliente -->|Manual de usuario| Manual[Manual de usuario]
    PerfilCliente -->|Política de privacidad| Politica[Política de privacidad]
    PerfilCliente -->|Términos y condiciones| Terminos[Términos y condiciones]
```

## Barbero

```mermaid
flowchart TD
    HomeBarbero[Panel del barbero]
    HomeBarbero -->|Icono perfil| PerfilBarberoPro[Perfil profesional]
    HomeBarbero -->|Icono salir| Login
    HomeBarbero -->|Gestionar agenda| Agenda[Agenda del día]
    HomeBarbero -->|Interruptor ubicación| HomeBarbero
    HomeBarbero -->|Servicios que atiendo| MisServicios[Servicios que atiendo]
    HomeBarbero -->|Mis fotos| MisFotos[Mis fotos portafolio]
    HomeBarbero -->|Mi perfil| PerfilBarberoPro
    HomeBarbero -->|Asesor IA| ChatIA[Asesor de estilo con IA]
    HomeBarbero -->|Barra: Inicio| HomeBarbero
    HomeBarbero -->|Barra: Agenda| Agenda
    HomeBarbero -->|Barra: Horarios| Horarios[Mis horarios]

    Agenda -->|Actualizar| Agenda
    Agenda -->|Calendario| Agenda
    Agenda -->|Flechas semana| Agenda
    Agenda -->|Hoy| Agenda
    Agenda -->|Ocultar cerradas| Agenda
    Agenda -->|Tarjeta de cita| DetalleCita[Detalle de cita]
    Agenda -->|Confirmar| Agenda
    Agenda -->|Completar| Agenda
    Agenda -->|Menú de cita| Agenda

    Agenda -->|Horarios link| Horarios

    Horarios -->|+ / Agregar jornada| CrearJornada[Crear jornada]
    Horarios -->|Menú de tarjeta| Horarios
    CrearJornada -->|Crear jornada| Horarios
    CrearJornada -->|Cancelar| Horarios

    MisServicios -->|Interruptor| MisServicios
    MisServicios -->|GUARDAR SERVICIOS| MisServicios

    MisFotos -->|AGREGAR FOTOS| MisFotos
    MisFotos -->|Papelera| MisFotos
    MisFotos -->|PUBLICAR FOTOS| MisFotos
    MisFotos -->|Descartar selección| MisFotos

    PerfilBarberoPro -->|Cámara avatar| PerfilBarberoPro
    PerfilBarberoPro -->|Editar| PerfilBarberoPro
    PerfilBarberoPro -->|Contraseña| CambiarPass[Cambiar contraseña]
    PerfilBarberoPro -->|Compartir ubicación| PerfilBarberoPro
    PerfilBarberoPro -->|Subir otro documento| PerfilBarberoPro
    PerfilBarberoPro -->|CERRAR SESIÓN| Login
```

## Administrador

```mermaid
flowchart TD
    HomeAdmin[Panel del administrador]
    HomeAdmin -->|Icono perfil| PerfilAdmin[Datos del administrador]
    HomeAdmin -->|Icono salir| Login
    HomeAdmin -->|Indicador Usuarios| Usuarios[Gestión de usuarios]
    HomeAdmin -->|Indicador Barberos| BarberosAdmin[Equipo profesional]
    HomeAdmin -->|Indicador Servicios| ServiciosAdmin[Catálogo de servicios]
    HomeAdmin -->|Indicador Citas| CitasAdmin[Agenda general]
    HomeAdmin -->|Verificar barberos| Verificar[Verificación de diplomas]
    HomeAdmin -->|Ver todas citas| CitasAdmin

    Usuarios -->|Buscador| Usuarios
    Usuarios -->|Filtro por rol| Usuarios
    Usuarios -->|Menú de tarjeta| Usuarios
    Usuarios -->|Botón flotante Nuevo usuario| CrearUsuario[Crear/editar usuario]
    CrearUsuario -->|Guardar| Usuarios

    ServiciosAdmin -->|Nuevo servicio| CrearServicio[Crear/editar servicio]
    ServiciosAdmin -->|Menú de tarjeta| ServiciosAdmin
    CrearServicio -->|Guardar| ServiciosAdmin

    Verificar -->|Aprobar| Verificar
    Verificar -->|Rechazar| Verificar
```

## Resumen de transiciones

| Origen | Destino | Trigger |
| --- | --- | --- |
| Splash | Login / Home | Automático (según sesión) |
| Login | Home | Iniciar sesión exitoso |
| Login | Register | Crear cuenta |
| Login | ForgotPassword | ¿Olvidaste tu contraseña? |
| Register | Home (cliente) | CREAR CUENTA |
| Register | Home (barbero) | REGISTRARME COMO BARBERO |
| ForgotPassword | ResetPassword | ENVIAR CÓDIGO |
| ResetPassword | Login | CAMBIAR CONTRASEÑA |
| HomeCliente | Citas | Barra / Ver mis citas |
| HomeCliente | Barberos | Barra / Buscar barberos |
| HomeCliente | Servicios | Tarjeta Servicios |
| HomeCliente | PerfilCliente | Icono perfil |
| HomeCliente | ChatIA | Asesor de estilo IA |
| HomeCliente | Reservar | Botón flotante Reservar |
| Barberos | PerfilBarbero | Tarjeta del barbero |
| Barberos | Reservar | Reservar en tarjeta |
| PerfilBarbero | Reservar | Reservar cita |
| PerfilBarbero | MapaBarbero | Ubicación |
| Reservar | Citas | CONFIRMAR RESERVA |
| Citas | Reservar | Reprogramar / Nueva cita |
| HomeBarbero | Agenda | Barra / Gestionar |
| HomeBarbero | Horarios | Barra / Mis horarios |
| HomeBarbero | MisServicios | Servicios que atiendo |
| HomeBarbero | MisFotos | Mis fotos |
| HomeBarbero | PerfilBarberoPro | Mi perfil / Icono perfil |
| Agenda | Horarios | Link en agenda |
| Horarios | CrearJornada | + / Agregar jornada |
| HomeAdmin | Usuarios | Indicador Usuarios |
| HomeAdmin | BarberosAdmin | Indicador Barberos |
| HomeAdmin | ServiciosAdmin | Indicador Servicios |
| HomeAdmin | CitasAdmin | Indicador Citas |
| HomeAdmin | Verificar | Verificar barberos |
| PerfilCliente | Manual / Política / Términos | Botones en perfil |
| PerfilCliente | Login | CERRAR SESIÓN |
