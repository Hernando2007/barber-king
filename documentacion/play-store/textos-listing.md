# Textos para la ficha de Google Play

Copia estos textos en **Play Console → Presencia en Play Store → Ficha principal**.
Están en español (Latinoamérica) y respetan los límites de caracteres de Google.

## Política de privacidad en Play Console

En **Play Console → tu app → Política y programas → Política de privacidad** pega
esta URL exacta:

```text
https://barber-king.onrender.com/public/politica-privacidad.html
```

La página responde por HTTPS, es pública y es HTML normal. La app abre esa misma
URL desde el login, el registro y Mi perfil, así que el vínculo existe también
dentro de la app.

---

## Identidad

| Campo | Valor |
| --- | --- |
| Nombre de la app | **Barber King** |
| Categoría | Estilo de vida |
| Correo de contacto | `hernandobotellovargas2007@gmail.com` |
| Sitio web | `https://barber-king.onrender.com` |
| Política de privacidad | `https://barber-king.onrender.com/public/politica-privacidad.html` |
| Eliminación de cuenta | `https://barber-king.onrender.com/public/eliminar-cuenta.html` |
| Eliminación de datos | `https://barber-king.onrender.com/public/eliminar-datos.html` |
| Gratis | Sí |
| Anuncios | No |

---

## Descripción corta (máx. 80 caracteres)

```text
Reserva tu corte y encuentra barberos cerca, todo en una sola app.
```

> 66 caracteres.

---

## Descripción completa (máx. 4000 caracteres)

```text
Barber King es la app de barbería que conecta clientes y barberos en un solo lugar. Encuentra profesionales cerca de ti, reserva tu cita y gestiona tu agenda, todo desde el teléfono.

¿QUÉ PUEDES HACER?

Para clientes
• Explora el catálogo de servicios y conoce precios y duración antes de reservar.
• Encuentra barberos cerca de ti en el mapa.
• Reserva tu cita según la disponibilidad real y los horarios de atención.
• Consulta el historial y el estado de tus citas.
• Califica y deja reseñas de los barberos.
• Recibe recordatorios de tus próximas citas.
• Edita tu perfil y tu foto cuando quieras.

Para barberos
• Administra tu agenda y tus citas del día.
• Configura tus horarios de atención por día de la semana.
• Publica los servicios que ofreces y su precio.
• Muestra tu portafolio de trabajos y tu diploma o certificado.
• Comparte tu ubicación para que los clientes te encuentren.

Para administradores
• Panel con métricas generales del negocio.
• Gestión completa de usuarios, servicios, barberos, citas y reseñas.

INTELIGENCIA ARTIFICIAL
• Un asesor virtual responde tus dudas sobre servicios, precios y reservas.
• ¿No sabes qué corte te queda? Envía una foto y recibe recomendaciones de estilo.

TU CUENTA, TUS DATOS
• Puedes eliminar tu cuenta y tus datos desde Mi perfil → Eliminar cuenta, o solicitar la eliminación por correo.
• Todas las comunicaciones viajan cifradas mediante HTTPS.
• No vendemos tus datos ni mostramos anuncios.

Barber King está pensada para mayores de 16 años.

¿Dudas o sugerencias? Escríbenos a hernandobotellovargas2007@gmail.com.
```

> La descripción completa tiene menos de 4000 caracteres.

---

## Capturas sugeridas (mínimo 2, máximo 8)

Usa las imágenes de `documentacion/_prueba/png/`. Orden recomendado:

| # | Pantalla | Archivo |
| --- | --- | --- |
| 1 | Inicio de sesión | `02-login.png` |
| 2 | Registro | `03-registro.png` |
| 3 | Catálogo de servicios | `06-servicios.png` |
| 4 | Barberos disponibles | `08-barberos.png` |
| 5 | Reserva de cita | `09-citas.png` |
| 6 | Perfil del barbero | `10-perfil.png` |
| 7 | Chat con el barbero | `12-chat.png` |
| 8 | Asistente con IA | `13-chat-ia.png` |

> Verifica que los nombres coincidan con los archivos reales de
> `documentacion/_prueba/png/`. Puedes reemplazar cualquiera por capturas nuevas
> tomadas desde el AAB de release.

---

## Gráfico destacado

- Archivo: `grafico-destacado-1024x500.png`
- Texto incluido: “BARBER KING · Cortes, citas y barberos en una sola app”.

## Icono

- Archivo: `icono-play-512.png`
- 512×512 px, PNG de 32 bits sin transparencia.

---

## Seguridad de los datos (Data Safety)

Responde el formulario así:

### Recogida y uso

| Categoría | ¿Se recoge? | ¿Se comparte? | Finalidad | Obligatorio |
| --- | --- | --- | --- | --- |
| Nombre | Sí | Sí (Supabase, Render) | Funcionalidad de la app, gestión de cuentas | Sí |
| Correo electrónico | Sí | Sí (Supabase, Render, proveedor de correo) | Cuenta, inicio de sesión, comunicaciones | Sí |
| Número de teléfono | Sí | Sí (Supabase, Render) | Contacto y gestión de citas | No |
| Fecha de nacimiento | Sí | Sí (Supabase, Render) | Perfil de usuario | No |
| Fotos | Sí | Sí (Cloudinary, Groq) | Foto de perfil, portafolio, diploma, asesor IA | No |
| Ubicación aproximada | Sí | Sí (Supabase, Render) | Mapa de barberos cercanos | No |
| Ubicación precisa | Sí | Sí (Supabase, Render) | Compartir ubicación del barbero y del cliente | No |
| Historial de citas | Sí | Sí (Supabase, Render) | Funcionalidad principal | Sí |
| Reseñas | Sí | Sí (Supabase, Render) | Reputación de barberos | No |
| Mensajes de chat | Sí | Sí (Supabase, Render, Groq) | Comunicación y asesor IA | No |
| Archivos y documentos | Sí | Sí (Cloudinary, Groq) | Diploma y certificado del barbero | No |
| Calendario del dispositivo | No | No | Se escribe un evento por cita confirmada | — |
| Identificadores del dispositivo | Sí | Sí (Sentry) | Sesión, notificaciones y diagnóstico | Sí |
| Registros de errores | Sí | Sí (Sentry) | Diagnóstico y seguridad | Sí |

### Prácticas de seguridad

- Los datos se cifran en tránsito: **Sí** (HTTPS).
- Puedes solicitar la eliminación de tus datos: **Sí**.
- La app ofrece eliminación de cuenta dentro de la app: **Sí**.
- Los datos no se venden a terceros: **Sí** (no se venden).
- No se usan datos para publicidad: **Sí** (no se usan).

### Enlaces que pide el formulario

- URL de la política de privacidad:
  `https://barber-king.onrender.com/public/politica-privacidad.html`
- URL de eliminación de cuenta:
  `https://barber-king.onrender.com/public/eliminar-cuenta.html`

---

## Clasificación de contenido (IARC)

| Pregunta | Respuesta |
| --- | --- |
| Categoría | Estilo de vida |
| Violencia | No |
| Contenido sexual | No |
| Lenguaje soez | No |
| Drogas, alcohol o tabaco | No |
| Apuestas | No |
| Interacción entre usuarios | Sí (reseñas y fotos) |
| Compartir ubicación | Sí |
| Compras dentro de la app | No |
| Anuncios | No |
| Público objetivo | 16+ |

---

## App access (acceso para revisores)

La app exige iniciar sesión. En **Play Console → Acceso a la app** elige
“Todas o algunas funciones están restringidas” y agrega:

```text
Cliente:
Usuario: cliente.demo@barberking.com
Contraseña: Demo1234*

Barbero:
Usuario: barbero.demo@barberking.com
Contraseña: Demo1234*

Administrador:
Usuario: admin.demo@barberking.com
Contraseña: Demo1234*
```

Instrucciones para el revisor:

```text
Inicia sesión con cualquiera de las cuentas. La cuenta de cliente permite
reservar citas, ver barberos, chatear y usar el asesor con IA. La cuenta de
barbero permite ver la agenda y gestionar horarios. La cuenta de administrador
abre el panel de gestión. Para probar la eliminación de cuenta: Mi perfil →
Eliminar cuenta (usa una cuenta de prueba, no la del revisor).
```
