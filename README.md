# TV para Roku

Reproductor de listas IPTV (M3U) con guía de programación para Roku.

Es la versión para Roku de la app TV de Samsung (Tizen), con la misma interfaz: inicio con vistos recientemente y fútbol en vivo y próximo, guía de programación con vista previa, lista de canales, barra del canal y ajustes.

## Funciones

- Listas M3U con o sin extensión, también enlaces de GitHub
- Canales con el mismo tvg-id juntos en uno con varias opciones
- Guía EPG (XML y .gz) emparejada por id o por nombre
- Favoritos, avisos de programas y canal anterior
- Pósters de TMDB con tu propia clave
- Escribir listas y guías con el control o desde el teléfono con un código QR
- Español, inglés y portugués

## Controles

| Botón | Acción |
|---|---|
| ▲ ▼ | Cambiar de canal |
| OK | Mostrar la barra del canal |
| OK dos veces | Lista de canales |
| ◀ ▶ | Programas anteriores y siguientes en la barra |
| ⏪ ⏩ | Cambiar de opción del canal (en la guía, cambiar de grupo) |
| ↺ | Canal anterior |
| ▶❙❙ | Lista de canales (en la guía, pantalla completa) |
| ✱ | Opciones |
| ← (Regresar) | Desde un canal, volver al inicio |
| ▲ en el inicio | Ir a Ajustes (botón de arriba a la izquierda) |

## Instalación

TV está disponible como app beta de Roku con el código **TVETV**.

1. Entra a [my.roku.com/account/add?channel=TVETV](https://my.roku.com/account/add?channel=TVETV) e inicia sesión con la misma cuenta de Roku que tiene tu tele.
2. Si te pide el código, escribe `TVETV` y toca **Agregar app**.
3. Acepta el aviso de app no certificada.
4. En tu Roku ve a **Configuración → Sistema → Actualización del sistema → Buscar ahora**. La app aparece en tu pantalla de inicio.

La beta admite hasta 20 usuarios y vence el 6 de abril de 2027. Las actualizaciones llegan solas.

### Modo desarrollador

También puedes descargar el zip de [Releases](../../releases) e instalarlo desde la página de Modo Desarrollador de tu Roku (`http://IP_DE_TU_ROKU` → **Upload → Replace with zip**). Esa versión ocupa el lugar de la app de desarrollador.

## Primeros pasos

Al abrir la app por primera vez, escribe la dirección de tu lista M3U y, si tienes, la de tu guía EPG. Puedes escribirlas con el control o desde tu teléfono escaneando el código QR. Para cambiarlas después, regresa al inicio y sube hasta el botón de Ajustes.

- [Política de privacidad](PRIVACIDAD.md)
- [Términos de uso](TERMINOS.md)
