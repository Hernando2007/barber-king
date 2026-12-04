## Barber King

**Proyecto:** Aplicaci├│n m├│vil para gesti├│n de barber├¡a
**Versi├│n:** 1.1 (mejorada)
**Fecha:** 27 de noviembre de 2026
**Autores:** Yonanderson Marroqu├¡n, Hernando Botello

---

## 1. Introducci?n
### 1.1 Prop?sito

Este documento especifica los requisitos de software de **Barber King**, una aplicaci├│n m├│vil multiplataforma que conecta clientes con barberos profesionales. Est├í dirigido a desarrolladores, analistas, testers y stakeholders del proyecto.

### 1.2 Alcance

Barber King opera en barber├¡as de Colombia (inicialmente municipios, con posibilidad de expansi├│n nacional e internacional). Permite a clientes buscar barberos, consultar servicios y precios, reservar turnos, calificar y recibir recomendaciones de corte mediante inteligencia artificial. Los barberos gestionan su agenda, horarios, servicios, portafolio y ubicaci├│n.


El sistema incluye:

- Aplicaci├│n m├│vil para Android (preparada para iOS y Web).
- API REST en Node.js para la l├│gica de negocio.
- Base de datos en Supabase (PostgreSQL).
- Almacenamiento de archivos en Cloudinary.
- Asesor de estilo con inteligencia artificial (Groq).
- Notificaciones y recordatorios de citas.

No incluye pasarela de pagos ni chat directo entre usuarios; la comunicaci├│n se realiza a trav├®s del asesor de IA.

### 1.3 Justificaci?n

Los clientes enfrentan dificultad para encontrar barberos calificados cerca de su ubicaci├│n, falta de informaci├│n sobre precios y disponibilidad, e imposibilidad de reservar con anticipaci├│n. Los barberos tienen visibilidad limitada, gesti├│n manual de turnos y p├®rdida de clientes potenciales. Barber King resuelve estas problem├íticas digitalizando la relaci├│n cliente-barbero.

### 1.4 Personal involucrado

| Nombre | Rol | Responsabilidades | Contacto |
| --- | --- | --- | --- |
| Yonanderson Marroqu├¡n | Analista de requisitos / Desarrollador | Levantamiento de requisitos, documentaci├│n t├®cnica | yonandersonmarroquin13@gmail.com |
| Hernando Botello | Desarrollador / Analista de requisitos | Dise├▒o de diagramas, implementaci├│n | hernandobotellovargas2007@gmail.com |

### 1.5 Definiciones, acr?nimos y abreviaturas

- **Cliente:** persona que utiliza los servicios del barbero y reserva citas desde la app.
- **Barbero:** profesional que ofrece servicios de corte, afeitado y cuidado personal.
- **SRS:** Software Requirements Specification.
- **API:** Application Programming Interface.
- **BD:** Base de datos.
- **UI/UX:** Interfaz de usuario / Experiencia de usuario.
- **JWT:** JSON Web Token.
- **RLS:** Row Level Security.

### 1.6 Referencias

- Repositorio: github.com/Hernando2007/barber-king
- Backend: barber-king.onrender.com
- Documentaci├│n de Flutter: flutter.dev
- Documentaci├│n de Supabase: supabase.com/docs

## 2. Descripci?n general
### 2.1 Objetivo general

Dar a conocer el trabajo de diferentes barberos y generar una forma r├ípida para que las personas encuentren un barbero seg├║n sus gustos y ubicaci├│n.

### 2.2 Objetivos espec?ficos

- Implementar un sistema de registro y perfiles diferenciados para barberos y clientes.
- Desarrollar un motor de b├║squeda con filtros por ubicaci├│n, precio, especialidad y calificaci├│n.
- Crear un sistema de reservas en tiempo real que sincronice la disponibilidad de los barberos.
- Integrar un sistema de calificaciones y rese├▒as verificadas.
- Ofrecer un asesor de estilo con inteligencia artificial que recomienda cortes a partir de una foto.

### 2.3 Perspectiva del producto

Barber King es una aplicaci├│n m├│vil gratuita que conecta la demanda de servicios de barber├¡a con la oferta de profesionales. Elimina barreras como la b├║squeda manual y las citas presenciales, ofreciendo una soluci├│n digital integral.

### 2.4 Funcionalidad del producto

- Registro y gesti├│n de perfiles (barberos y clientes).
- B├║squeda y filtrado de barberos.
- Reserva de turnos en tiempo real.
- Calificaciones y rese├▒as.
- Asesor de estilo con IA.
- Gesti├│n de horarios y disponibilidad.
- Portafolio de trabajos y verificaci├│n de diplomas.
- Ubicaci├│n en tiempo real de barberos.

![Diagrama general del sistema](imagenes-srs/pagina-12-1.png)

### 2.5 Caracter?sticas del usuario

- **Barberos:** digitalizan su agenda, ampl├¡an su visibilidad, gestionan reservas, muestran portafolio, precios y disponibilidad.
- **Clientes:** exploran opciones por ubicaci├│n, presupuesto y rese├▒as, y reservan turnos.
- **Administradores:** gestionan usuarios, servicios, barberos, citas y rese├▒as.


| Rol | Descripci├│n | Permisos principales |
| --- | --- | --- |
| Cliente | Busca barberos y reserva citas | Buscar, reservar, calificar, editar perfil |
| Barbero | Ofrece servicios y gestiona agenda | Gestionar horarios, servicios, portafolio, ubicaci├│n |
| Administrador | Gestiona el negocio | Usuarios, servicios, barberos, citas, verificaciones |

### 2.6 Suposiciones y dependencias

**Suposiciones**

- Los barberos mantendr├ín sus perfiles actualizados con informaci├│n veraz.
- Los clientes priorizar├ín a los barberos mejor calificados.
- Las rese├▒as honestas generar├ín confianza en la plataforma.
- La IA reducir├í la indecisi├│n de nuevos usuarios.

---


**Dependencias y restricciones**

- Depende de que los barberos mantengan actualizada su disponibilidad en tiempo real.
- La precisi├│n de la IA depende de la calidad, iluminaci├│n y ├íngulo de la foto.
- Requiere conexi├│n a internet.
- Los grupos etarios objetivo son 16-17 y mayores de 18 a├▒os.

### 2.7 Evoluci?n previsible del sistema

El sistema Barber King est? dise?ado para facilitar la gesti?n de turnos y la visibilidad de los barberos. A futuro se contempla:

- **Ampliaci?n de pagos:** incorporar opciones de pago y abonos dentro de la aplicaci?n.
- **Mejoras en la IA:** ampliar las recomendaciones de estilo y el an?lisis de imagen.
- **M?s canales de notificaci?n:** reforzar avisos y recordatorios seg?n las necesidades del negocio.
- **Expansi?n del servicio:** adaptar la aplicaci?n a nuevas barber?as y ciudades.

## 3. Requisitos espec?ficos
### 3.1 Requisitos comunes de los interfaces
#### 3.1.1 Interfaces de usuario

Aplicaci?n m?vil para Android con interfaz t?ctil, dise?ada en modo oscuro y con navegaci?n por pantallas. Los usuarios interact?an mediante formularios, botones, listas y carga de im?genes.

#### 3.1.2 Interfaces de hardware

Tel?fono inteligente Android (versi?n 8.0 o superior) con c?mara, acceso a internet y almacenamiento para fotos de perfil y portafolio. Para pruebas se us? un equipo Samsung SM-A266M.

#### 3.1.3 Interfaces de Software

Frontend en Flutter/Dart, backend en Node.js con Express, base de datos PostgreSQL en Supabase, almacenamiento de archivos en Cloudinary y servicio de IA con Groq.

#### 3.1.4 Interfaces de comunicaci?n

Comunicaci?n cliente-servidor por HTTPS mediante API REST en formato JSON. El backend se expone en Render y la app consume los endpoints bajo `/api`.

### 3.2 Requisitos funcionales

#### RF001 - Registrar barbero

![Diagrama de caso de uso](imagenes-srs/pagina-14-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Registrar barbero |
| Actor(es) | Barbero, sistema |
| Descripci├│n | Permite a un barbero crear su perfil profesional. |
| Flujo principal | Seleccionar "Registrarse como Barbero" ÔåÆ completar datos personales, especialidad, experiencia, descripci├│n, diploma y fotos ÔåÆ sistema valida ÔåÆ crea perfil ÔåÆ env├¡a confirmaci├│n. |
| Resultado esperado | Barbero registrado con perfil profesional activo o pendiente de verificaci├│n. |


#### RF002 - Registrar cliente

![Diagrama de caso de uso](imagenes-srs/pagina-15-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Registrar cliente |
| Actor(es) | Cliente |
| Descripci├│n | Permite crear una cuenta como cliente. |
| Flujo principal | Seleccionar "Registrarse como Cliente" ÔåÆ completar datos b├ísicos ÔåÆ sistema valida ÔåÆ crea cuenta ÔåÆ env├¡a confirmaci├│n. |
| Resultado esperado | Cliente registrado exitosamente. |


#### RF003 - Inicio de sesi├│n (barbero)

![Diagrama de caso de uso](imagenes-srs/pagina-16-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Inicio de sesi├│n (barbero) |
| Actor(es) | Barbero |
| Descripci├│n | Permite al barbero acceder a su panel profesional. |
| Flujo principal | Ingresar correo y contrase├▒a ÔåÆ sistema valida ÔåÆ acceso al panel. |
| Resultado esperado | Inicio de sesi├│n exitoso. |


#### RF004 - Inicio de sesi├│n (cliente)

![Diagrama de caso de uso](imagenes-srs/pagina-17-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Inicio de sesi├│n (cliente) |
| Actor(es) | Cliente |
| Descripci├│n | Permite al cliente acceder a la app. |
| Flujo principal | Ingresar correo y contrase├▒a (o Google) ÔåÆ sistema valida ÔåÆ acceso al panel. |
| Resultado esperado | Inicio de sesi├│n exitoso. |


#### RF005 - Recuperar contrase├▒a

![Diagrama de caso de uso](imagenes-srs/pagina-18-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Recuperar contrase├▒a |
| Actor(es) | Barbero, cliente |
| Descripci├│n | Permite restablecer la contrase├▒a olvidada. |
| Flujo principal | Ingresar correo ÔåÆ sistema env├¡a c├│digo ÔåÆ ingresar c├│digo y nueva contrase├▒a ÔåÆ confirmar. |
| Resultado esperado | Contrase├▒a restablecida exitosamente. |


#### RF006 - Perfil del barbero

![Diagrama de caso de uso](imagenes-srs/pagina-19-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Perfil del barbero |
| Actor(es) | Barbero |
| Descripci├│n | Permite gestionar horarios, datos personales y laborales. |
| Flujo principal | Editar informaci├│n personal, profesional, horarios, precios, servicios, ubicaci├│n, diploma. |
| Resultado esperado | Datos actualizados exitosamente. |


#### RF007 - Perfil del cliente

![Diagrama de caso de uso](imagenes-srs/pagina-20-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Perfil del cliente |
| Actor(es) | Cliente |
| Descripci├│n | Permite organizar el perfil del cliente. |
| Flujo principal | Editar informaci├│n personal, preferencias de notificaciones. |
| Resultado esperado | Datos actualizados exitosamente. |


#### RF008 - Buscar barbero

![Diagrama de caso de uso](imagenes-srs/pagina-21-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Buscar barbero |
| Actor(es) | Cliente |
| Descripci├│n | Permite encontrar barberos seg├║n criterios. |
| Flujo principal | Seleccionar "Buscar Barberos" ÔåÆ aplicar filtros (ubicaci├│n, precio, especialidad, calificaci├│n) ÔåÆ sistema muestra lista ÔåÆ seleccionar barbero. |
| Resultado esperado | Lista de barberos filtrados. |


#### RF009 - Reservar turno

![Diagrama de caso de uso](imagenes-srs/pagina-22-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Reservar turno |
| Actor(es) | Cliente |
| Descripci├│n | Permite reservar un turno con un barbero. |
| Flujo principal | Seleccionar barbero ÔåÆ ver horarios disponibles ÔåÆ elegir fecha y hora ÔåÆ sistema verifica disponibilidad ÔåÆ confirmar reserva ÔåÆ sistema notifica a cliente y barbero. |
| Resultado esperado | Turno reservado exitosamente. |


#### RF010 - Gestionar horarios

![Diagrama de caso de uso](imagenes-srs/pagina-23-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Gestionar horarios |
| Actor(es) | Barbero |
| Descripci├│n | Permite gestionar horarios de trabajo y disponibilidad. |
| Flujo principal | Acceder a "Mis Horarios" ÔåÆ modificar horarios, bloques de tiempo o marcar d├¡as no laborales ÔåÆ sistema actualiza disponibilidad. |
| Resultado esperado | Horarios actualizados correctamente. |


#### RF011 - Chat (asesor de IA)

![Diagrama de caso de uso](imagenes-srs/pagina-24-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Chat (asesor de IA) |
| Actor(es) | Cliente, barbero |
| Descripci├│n | Permite consultar al asesor de estilo con IA. |
| Flujo principal | Escribir pregunta o subir foto ÔåÆ IA analiza y responde con recomendaciones basadas en el cat├ílogo. |
| Resultado esperado | Respuesta generada exitosamente. |


#### RF012 - Sistema de calificaci├│n

![Diagrama de caso de uso](imagenes-srs/pagina-25-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Sistema de calificaci├│n |
| Actor(es) | Cliente |
| Descripci├│n | Permite dejar calificaci├│n (1 a 5 estrellas) y rese├▒a al barbero. |
| Flujo principal | Calificar con estrellas ÔåÆ escribir comentario opcional ÔåÆ publicar. |
| Resultado esperado | Comentario y calificaci├│n publicados. |


#### RF013 - Recomendaci├│n de corte por IA

![Diagrama de caso de uso](imagenes-srs/pagina-26-1.png)


| Campo | Detalle |
| --- | --- |
| Nombre del caso de uso | Recomendaci├│n de corte por IA |
| Actor(es) | Cliente |
| Descripci├│n | Ayuda a clientes indecisos a escoger un corte mediante an├ílisis de una foto. |
| Flujo principal | Subir foto ÔåÆ IA analiza el rostro ÔåÆ IA recomienda corte. |
| Resultado esperado | Recomendaci├│n de corte generada. |


### 3.3 Requisitos no funcionales

| ID | Nombre | Prop├│sito | Descripci├│n | Prioridad |
| --- | --- | --- | --- | --- |
| RNF001 | Autenticaci├│n | Verificar identidad del usuario | Login con correo/contrase├▒a y Google; tokens JWT | Alta |
| RNF002 | Seguridad | Proteger la informaci├│n | Hash bcrypt, HTTPS, RLS en Supabase, rate limiting | Alta |
| RNF003 | Rendimiento | Respuesta r├ípida | Tiempo de respuesta < 3 segundos en operaciones comunes | Media |
| RNF004 | Usabilidad | Facilidad de uso | Interfaz intuitiva, accesible, con feedback claro | Alta |
| RNF005 | Confiabilidad | Operaci├│n sin errores | Manejo de errores y reintentos; logs en Sentry | Media |
| RNF006 | Disponibilidad | Servicio disponible | Backend en Render con reinicio autom├ítico | Media |
| RNF007 | Mantenibilidad | Facilidad de cambio | C├│digo modular, pruebas unitarias | Media |
| RNF008 | Privacidad | Protecci├│n de datos | Pol├¡tica de privacidad, eliminaci├│n de datos, cifrado en tr├ínsito | Alta |

#### 3.3.1 Otros requisitos

- Compatibilidad con Android 8.0 o superior.
- Soporte para modo oscuro/claro seg├║n el sistema.
- Cumplimiento con las pol├¡ticas de Google Play (Data Safety, pol├¡tica de privacidad, eliminaci├│n de cuenta).
- Soporte para espa├▒ol (Colombia).

---

## 4. Ap?ndices
### 4.1 Documentaci?n de an?lisis

Los casos de uso y diagramas de an?lisis del sistema se encuentran documentados en la secci?n 3.2 Requisitos funcionales (RF001 a RF013), donde cada requisito incluye su diagrama y su descripci?n.

#### 4.1.1 Diagrama de clases

El modelo de clases del sistema se representa a trav?s de las entidades principales: Usuario, Barbero, Cliente, Servicio, Cita, Horario, Rese?a, Foto de portafolio y Verificaci?n. La relaci?n central se da entre usuarios, citas y servicios.

### 4.2 Documentaci?n de dise?o del software

El dise?o de Barber King separa la aplicaci?n m?vil (Flutter) y la API (Node.js/Express). La app consume servicios REST y presenta vistas por rol: cliente, barbero y administrador.

#### 4.2.1 Interfaces gr?ficas

Las interfaces gr?ficas est?n documentadas en el manual de usuario y en el prototipo de Figma del proyecto. Incluyen pantallas de acceso, registro, agenda, servicios, perfil, chat de IA y administraci?n.

#### 4.2.2 Modelo arquitect?nico

La arquitectura es cliente-servidor. El cliente m?vil se comunica por HTTPS con la API REST; la API gestiona la l?gica de negocio, autenticaci?n y acceso a datos en Supabase y Cloudinary.

#### 4.2.3 Patrones de dise?o

Se usa separaci?n por capas (rutas, controladores, servicios y configuraci?n), componentes reutilizables en Flutter y manejo centralizado de configuraci?n de API y autenticaci?n.

#### 4.2.4 Modelo de datos
#### 4.2.4.1 Modelo relacional

La base de datos relacional en Supabase/PostgreSQL almacena usuarios, perfiles de barbero, servicios, citas, horarios, rese?as, portafolio y verificaciones, con claves for?neas entre entidades.

#### 4.2.4.2 Diccionario de datos

El diccionario de datos se encuentra asociado al esquema de base de datos del proyecto en Supabase y a las migraciones/definiciones usadas por el backend.

### 4.3 Tecnolog?as utilizadas

- **Frontend:** Flutter 3.47, Dart
- **Backend:** Node.js 20, Express 5
- **Base de datos:** Supabase (PostgreSQL)
- **Archivos:** Cloudinary
- **IA:** Groq (openai/gpt-oss-20b)
- **Correo:** Nodemailer (SMTP/Brevo/Resend)
- **Errores:** Sentry
- **Autenticaci├│n:** JWT, Google Sign-In

### 4.4 Repositorio y enlaces

- Repositorio: github.com/Hernando2007/barber-king
- Backend: barber-king.onrender.com
- Pol├¡tica de privacidad: barber-king.onrender.com/public/politica-privacidad.html

---

*Documento mejorado. Versi├│n 1.1.*
