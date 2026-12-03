# YTGate

Saca el YouTube de **toda tu red** por otro país (pensado para Albania) sin instalar nada en móviles, teles ni
ordenadores. Es [YTGate](https://github.com/m4rt0s/ytgate) empaquetado como app de Home Assistant.

## Cómo funciona

```
 Dispositivo de la LAN
        │ DNS: youtube.com → IP de HA
        ▼
 App YTGate (puertos 80 y 443 del host)
  ├─ 1. Relay SNI del Smart DNS  (lo normal)
  ├─ 2. VPN WireGuard            (de reserva)
  └─ 3. Directo por casa         (si todo falla)
```

1. Tu servidor DNS (AdGuard Home, Pi-hole…) **reescribe los nombres de YouTube a la IP de Home Assistant**.
2. YTGate recibe las conexiones en el 443 (TLS) y el 80 (HTTP) y las reenvía según el nombre (SNI), **sin descifrar nada**.
3. Prefiere un **relay SNI**: los servidores de un Smart DNS que reenvían YouTube desde el país elegido. Comprueba cada 30 s
   que responden con el certificado de Google y cada 10 minutos mide velocidad, país de YouTube y CAPTCHA.
   Usa un solo relay para toda la casa y solo cambia a uno más rápido cuando nadie está viendo nada.
4. Si no queda ningún relay usable, levanta **NordVPN** (WireGuard) en espacio de usuario. Mientras un relay
   funciona, la VPN queda en reserva, salvo que actives «Mantener la VPN conectada».
5. Guarda su estado (token de NordVPN, relays manuales, ajustes de AdGuard, estadísticas) en `/data`, que se conserva al actualizar.

## Requisitos

- **Puertos 80 y 443 del host libres.** No pueden ser otros: los dispositivos se conectan a YouTube en esos puertos.
  Si ya usas el 80 o el 443 (por ejemplo, con NGINX Proxy Manager), esta app no puede arrancar en el mismo host.
- Un servidor DNS en la LAN donde puedas crear **reescrituras** (AdGuard Home, Pi-hole, el router…).
- Al menos una salida: un perfil de **Smart DNS** con URL DoH (por ejemplo NextDNS) o una cuenta de **NordVPN**.
- **No la ejecutes a la vez que otra instancia de YTGate** que use las mismas reescrituras.

## Primeros pasos

1. En **Configuración**, pon en `relay_doh` la URL DoH de tu perfil de Smart DNS (`https://dns.nextdns.io/<perfil>`).
   Trátala como una contraseña. Puedes dejarla vacía y añadir relays a mano en la web.
2. Pulsa **Guardar** e **Iniciar**. Activa *Iniciar en el arranque* y *Watchdog*.
3. Abre el panel **YTGate** de la barra lateral:
   - Pestaña **Relays**: comprueba que aparecen relays sanos.
   - Pestaña **VPN** (opcional): pega tu token de NordVPN (Nord Account → NordVPN → Configuración manual).
4. Crea las reescrituras DNS apuntando a la **IP de Home Assistant**: a mano con la tabla siguiente o, si usas
   AdGuard Home, desde la pestaña **Servidor DNS** (ver más abajo).
5. Prueba desde un dispositivo de la LAN: la pestaña **Ahora** debe mostrar tráfico «Por relay».

## Reescrituras DNS

Apunta estos ocho nombres a la IP de Home Assistant:

| Reescritura | Qué sirve | Salida |
|---|---|---|
| `youtube.com` | Dominio raíz; redirige a `www` | Relay |
| `*.youtube.com` | `www`, `m`, `music`, `tv`, `accounts`… | Relay `www`/`m`; VPN el resto |
| `youtubei.googleapis.com` | API InnerTube: apps y reproductor web | Relay |
| `youtube.googleapis.com` | API antigua: vídeos incrustados, apps de TV | Relay |
| `*.googlevideo.com` | Flujos de vídeo y audio | Relay |
| `*.youtube-nocookie.com` | Vídeos incrustados en otras webs | Relay `www`; VPN el resto |
| `*.ytimg.com` | Miniaturas, scripts y estilos del reproductor | Directo |
| `*.ggpht.com` | Avatares y banners de canales | Directo |

`*.youtube.com` no cubre `youtube.com`: hacen falta las dos.

## Pestaña Servidor DNS

- **AdGuard Home**: con la dirección, el usuario y la contraseña de AdGuard Home, YTGate crea en «Reescrituras DNS»
  cada dominio de YouTube y sus subdominios, los repone si alguien los cambia y los quita al desactivarlo.
  En esta app **escribe en «IP de YTGate» la IP de Home Assistant**: si la dejas vacía, YTGate pondría la IP interna
  del contenedor, que los dispositivos no alcanzan.
- **AdGuard DNS** (el servicio en la nube): con una API key, YTGate escribe el relay activo en las reglas de uno de
  tus servidores DNS, para que los móviles fuera de casa salgan por el mismo relay que la casa.

## Opciones

- `relay_doh`: URL DoH (RFC 8484) del Smart DNS. YTGate pregunta por un nombre de `googlevideo.com` que no existe:
  un DNS normal no devuelve nada, así que cada IP que devuelva es un relay. Vacío: solo relays manuales.
- `relay_countries`: regiones de YouTube válidas para un relay, separadas por comas. Vacío: `US,AL`
  (YouTube dice `US` en Albania porque no tiene versión local).

## Acceso

| Cómo | Dónde |
|---|---|
| Panel de la barra lateral (Ingress) | **YTGate** |
| Directo en tu red | `http://IP-de-HA/` |
| API | `http://IP-de-HA/api/state` |
| Métricas Prometheus | `http://IP-de-HA/metrics` |

La web no tiene login: no expongas los puertos 80 y 443 a Internet.

## Solución de problemas

- **Un dispositivo sigue viendo YouTube desde casa**: usa su propio DNS cifrado (Chrome «DNS seguro», Android «DNS privado»,
  Relay privado de iCloud, DoH de Firefox) y se salta las reescrituras. Desactívalo o bloquéalo en tu DNS.
- **La app no arranca y el registro habla de `address already in use`**: otro servicio del host usa el 80 o el 443.
- **Aparece un CAPTCHA de Google en la VPN**: las IPs de los proveedores de VPN son compartidas. Los relays con CAPTCHA se descartan solos.
- **Relays a 0**: comprueba la URL de `relay_doh` y que el perfil de Smart DNS tiene YouTube activado.

YTGate habla con la API de NordVPN como sus propios clientes. Úsala con tu cuenta y dentro de las condiciones de NordVPN.
