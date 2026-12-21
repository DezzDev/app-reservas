# App-reservas — Plataforma SaaS de gestión de reservas y citas online

## 1. Descripción del proyecto

App-reservas es una plataforma SaaS multiempresa diseñada para facilitar la gestión de citas y reservas de pequeños y medianos negocios que ofrecen servicios mediante atención programada.

La plataforma permite que cada negocio disponga de un espacio privado desde el que administrar su actividad, configurar sus servicios, gestionar profesionales, establecer horarios de atención y controlar las reservas de sus clientes.

Además, cada negocio cuenta con una página pública personalizada, accesible mediante un enlace propio, desde la que sus clientes pueden consultar los servicios disponibles y reservar citas online sin necesidad de crear una cuenta.

## 2. Objetivo del proyecto

El objetivo principal de App-reservas es digitalizar y simplificar el proceso de gestión de reservas, eliminando la dependencia de llamadas telefónicas y otros métodos manuales de organización de citas.

La plataforma busca ofrecer una solución centralizada que permita a los negocios optimizar su disponibilidad, reducir errores de planificación, evitar reservas duplicadas y mejorar la experiencia de sus clientes.

## 3. Funcionamiento de la plataforma

App-reservas contempla tres áreas principales de funcionamiento:

### 3.1. Registro, autenticación y gestión de usuarios

Los negocios pueden registrarse en App-reservas creando una cuenta de acceso y proporcionando la información básica de su establecimiento.

Durante el proceso de registro, el sistema crea el negocio y asocia a él un usuario propietario, que será el responsable inicial de administrar la plataforma.

Cada usuario dispone de credenciales propias, compuestas por un correo electrónico y una contraseña, que permiten acceder al panel privado de su negocio.

Un mismo negocio puede tener varios usuarios asociados, permitiendo que propietarios, administradores y empleados dispongan de cuentas individuales para acceder a las funcionalidades de gestión.

El sistema garantiza que cada usuario únicamente pueda acceder a la información y las operaciones autorizadas dentro de su negocio.

### 3.2. Panel de administración del negocio

Cada negocio dispone de un panel privado desde el que puede gestionar todos los aspectos relacionados con su actividad:

- **Gestión del negocio:** configuración de información general, datos de contacto y horarios de apertura.
- **Gestión de usuarios:** creación y administración de cuentas de acceso para los miembros del negocio.
- **Gestión de servicios:** creación y administración de servicios, incluyendo descripción, precio y duración.
- **Gestión de profesionales:** incorporación de empleados, asignación de servicios y configuración de horarios individuales.
- **Gestión de reservas:** consulta, creación, modificación, cancelación y seguimiento de citas.
- **Gestión de clientes:** consulta de información e historial de reservas.
- **Control de disponibilidad:** administración de descansos, vacaciones y bloqueos horarios.
- **Estadísticas:** visualización de información relacionada con las reservas y la actividad del negocio.

### 3.3. Página pública de reservas

Cada negocio dispone de una página pública personalizada mediante una URL propia.

Desde esta página, los clientes pueden:

1. Consultar los servicios disponibles.
2. Seleccionar el servicio que desean contratar.
3. Elegir un profesional concreto o seleccionar cualquier profesional disponible.
4. Consultar las fechas y horas disponibles.
5. Introducir sus datos personales.
6. Confirmar la reserva.

El sistema comprueba automáticamente la disponibilidad antes de confirmar cada cita y evita que un mismo profesional tenga reservas incompatibles.

## 4. Gestión inteligente de horarios y disponibilidad

Uno de los elementos fundamentales de App-reservas es su sistema de gestión de disponibilidad.

La plataforma contempla dos niveles de planificación:

- **Horario general del negocio:** establece los días y horas en los que el establecimiento presta sus servicios.
- **Horario individual de los profesionales:** permite establecer jornadas laborales personalizadas para cada empleado, respetando las restricciones generales del negocio.

El propietario puede gestionar descansos, vacaciones y bloqueos de disponibilidad.

Cuando se modifica un horario y existen reservas que entran en conflicto, App-reservas identifica las citas afectadas y ofrece alternativas para resolver la situación, como mantener excepciones horarias, reasignar profesionales o cancelar reservas.

Las reservas confirmadas nunca se modifican automáticamente.

## 5. Gestión de reservas y clientes

Los clientes pueden realizar reservas sin necesidad de registrarse en la plataforma. Sin embargo, sus datos quedan almacenados para permitir al negocio consultar su historial de citas y mantener un registro de su actividad.

Cada reserva conserva información relevante, como:

- Cliente.
- Servicio contratado.
- Profesional asignado.
- Fecha y horario.
- Precio acordado.
- Duración del servicio.
- Estado de la reserva.

Las reservas contemplan diferentes estados: confirmada, completada, cancelada y cliente no presentado.

Además, el sistema permite configurar los límites de antelación para realizar y cancelar reservas.

Las reservas canceladas se conservan en el sistema para mantener un historial de actividad.

## 6. Arquitectura multiempresa

App-reservas está concebido como una plataforma multiempresa (*multi-tenant*), lo que permite que diferentes negocios utilicen la misma aplicación de manera independiente.

Cada negocio dispone de su propia configuración, usuarios, profesionales, servicios, clientes y reservas.

Cada usuario está asociado a un único negocio y su acceso a la plataforma está limitado a la información y las operaciones autorizadas dentro de dicho establecimiento.

La separación de información garantiza que cada negocio únicamente pueda acceder y gestionar sus propios datos.

Aunque inicialmente el sistema estará orientado a negocios que trabajan con profesionales, su planteamiento contempla futuras ampliaciones para gestionar otros tipos de recursos reservables, como mesas de restaurantes o salas.

## 7. Alcance y evolución del proyecto

El desarrollo se plantea de forma incremental, priorizando inicialmente las funcionalidades esenciales para ofrecer un sistema de reservas completo y funcional.

Las futuras ampliaciones podrán incorporar:

- Notificaciones y recordatorios automáticos.
- Pagos online y anticipos.
- Planes de suscripción para negocios.
- Gestión de recursos físicos, como mesas y salas.
- Propuestas de modificación de reservas para los clientes.
- Integraciones con calendarios externos.
- Herramientas avanzadas de análisis y estadísticas.
- Sistema avanzado de roles y permisos para los usuarios de cada negocio.