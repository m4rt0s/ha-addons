# Registro de cambios

## 0.19.1

- Actualiza pypowerwall-server a la versión **0.19.1** de upstream. Notas de la versión: https://github.com/jasonacox/pypowerwall-server/releases/tag/v0.19.1

## 0.18.2

- Actualiza pypowerwall-server a la versión **0.18.2** de upstream. Notas de la versión: https://github.com/jasonacox/pypowerwall-server/releases/tag/v0.18.2

## 0.18.1

- Añade una opción para usar los acumulados de energía de Tesla Cloud con la conexión local. Requiere autenticación en Tesla y viene desactivada.

## 0.18.0

- Actualiza pypowerwall-server a la versión **0.18.0** de upstream. Notas de la versión: https://github.com/jasonacox/pypowerwall-server/releases/tag/v0.18.0

## 0.17.0

- Actualiza pypowerwall-server a la versión **0.17.0** de upstream. Notas de la versión: https://github.com/jasonacox/pypowerwall-server/releases/tag/v0.17.0

## 0.16.1

- Actualiza pypowerwall-server a la versión **0.16.1** de upstream. Notas de la versión: https://github.com/jasonacox/pypowerwall-server/releases/tag/v0.16.1

## 0.14.0

- Actualiza PyPowerwall Server de la 0.10.0 a la **0.14.0** (pypowerwall 0.22.2). Cambios que notarás:
  - Cada batería aparece como su propio dispositivo en Home Assistant (`Powerwall {serie}`); los ids y el historial de las entidades se conservan.
  - Los endpoints compatibles con el proxy antiguo (`/soe`, `/freq`, `/json`) devuelven lo mismo que el proxy. `/soe` da ahora el nivel bruto del gateway; el escalado de Tesla está en `/api/system_status/soe`.
  - Nuevos sensores MQTT: tensión y corriente de red.
  - Reintento automático con espera creciente de la conexión de control.
- Nuevas opciones: `failover` (conmutación automática de transporte), `local_first` (control local primero) y `battery_dispatch` (despacho de batería, desactivado: puede afectar a la garantía de la Powerwall).
- `neg_solar` mantiene **no** por defecto en la app de Home Assistant (la app original pasó a **sí** en la 0.12).
- Las opciones nuevas se pueden dejar vacías: se usa el valor por defecto de la app.

## 0.11.3

- Las opciones de **Configuración** se ordenan por grupos (Conexión, Rendimiento, Aspecto, Series, MQTT, Control y Avanzado); antes las de MQTT aparecían separadas.
- La **Documentación** pasa de tablas a listas, que se leen bien en el móvil, y el esquema de funcionamiento cabe en pantalla.
- Descripción de la ficha en español e inglés y logo con texto más grande.

## 0.11.2

- **CORS desactivado por defecto.** Antes la app permitía llamadas desde cualquier web (`*`). Ahora `cors_origins` viene vacío y bloquea CORS; añade orígenes separados por comas si los necesitas. El panel de la barra lateral y la consola no se ven afectados.
- Nueva pestaña **Documentación** (cómo funciona, requisitos, primeros pasos, tabla de todas las opciones con sus valores por defecto y solución de problemas).
- Nueva descripción en la ficha de la app, icono y logo.
- Este registro de cambios.

## 0.11.1

- Nuevas opciones: `health_check`, `fail_fast`, `suppress_network_errors`, `cors_origins`, `rate_limit_max_requests`, `rate_limit_window_seconds` y `rate_limit_max_buckets`.
- 39 opciones en total, todas con nombre y descripción en español e inglés.

## 0.11.0

- Más de 20 ajustes de la app como opciones de la interfaz (rendimiento, aspecto, series de datos, MQTT y control), con su valor por defecto rellenado y descritos en la propia pantalla de configuración.
- Solo se envían a la app los valores con contenido: dejar un campo vacío usa el valor por defecto de la app.
- Aviso en el registro si activas `mqtt_controls` sin `control_secret`.

## 0.10.3

- La consola se abre directamente en `/console` desde el panel y el botón *Abrir interfaz web*.
- Detección más robusta de la ruta de Ingress (la consola ya carga con estilos y scripts dentro de Home Assistant).

## 0.10.2

- Nueva opción `gateway_name`: nombre del dispositivo en Home Assistant (por defecto de la app: *Default Gateway*).

## 0.10.1

- Panel **Powerwall** en la barra lateral (Ingress) y botón *Abrir interfaz web*.

## 0.10.0

- Primera versión: PyPowerwall Server 0.10.0 como app de Home Assistant con opciones de gateway, zona horaria y MQTT.
