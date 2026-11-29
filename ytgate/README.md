# YTGate

**ES** · YouTube de **toda la casa** por otro país, sin instalar nada en los dispositivos. Tu DNS reescribe los
nombres de YouTube a Home Assistant y YTGate saca cada conexión por el mejor camino: un **relay SNI** de un
Smart DNS, una **VPN WireGuard** (Proton VPN o NordVPN) de reserva o, si todo falla, directo.

- Panel *YTGate* en la barra lateral (Ingress) o en `http://IP-de-HA/`
- Relays descubiertos por DoH, con salud, velocidad, país y CAPTCHA comprobados
- VPN en espacio de usuario: sin privilegios ni `/dev/net/tun`
- Basado en [m4rt0s/ytgate](https://github.com/m4rt0s/ytgate)

Necesitas los puertos 80 y 443 del host libres y reescrituras DNS (AdGuard Home, Pi-hole…). Lee la pestaña **Documentación**.

**EN** · YouTube for the **whole LAN** through another country, nothing installed on the devices. Your DNS points
YouTube's names at Home Assistant and YTGate sends each connection through a Smart DNS **SNI relay**, a
**WireGuard VPN** (Proton VPN or NordVPN) kept in reserve, or direct. Needs host ports 80 and 443 free and
DNS rewrites. See the **Documentation** tab.
