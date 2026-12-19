# PIT Box OS

## Español

PIT Box OS funciona como web independiente para F1 Clash. Incluye el catálogo de pilotos y piezas, los refuerzos, el comparador, el planificador de mejoras, los garajes personalizados y los trazados de los circuitos. El navegador permite cambiar entre español e inglés desde la cabecera.

En Ingeniería, Serie 12 combina una pieza por posición a los niveles de tu garaje. La referencia es el conjunto 4 de Box OS, que marcó 226 de velocidad, 221 de curvas, 142 de unidad de potencia, 134 de clasificación, 2.74 s en pits y 60 en modo adelantamiento con limitación de recursos y Thunderbolt +10 %. La comparación entre combinaciones usa los valores base de catálogo en las seis métricas. La tabla del auto muestra por separado la captura, su equivalente base y la propuesta.

En el preset, un atributo recibe más peso por cada circuito que lo pide. PIT minimiza la suma ponderada de los déficits proporcionales al cuadrado respecto al conjunto de referencia. Para pits, un tiempo menor es mejor. Ante déficits iguales, se elige el auto con más margen ponderado. Para elegir los dos atributos más fuertes entra en **Ingeniería → Prioridades → Ajustes del auto → Orden 1–4**. Al reordenar, los cuatro objetivos se asignan en ese orden, con pesos de 4, 3, 2 y 1. Pits y modo adelantamiento también cuentan. Tu garaje y los setups que guardes conservan el orden.

**Arranque en tu computadora**

1. Instala Node.js 24 o posterior y descomprime el ZIP.
2. Desde la carpeta que contiene este archivo, ejecuta `node server/portable.mjs`.
3. Abre `http://localhost:8787`. El servidor usa los módulos integrados de Node. Puedes elegir otro puerto con `PORT`.

**Publicación en tu propio dominio**

Usa un servidor con Node.js 24 o posterior y disco persistente. Configura `PIT_PUBLIC_ORIGIN` con la dirección HTTPS visible al jugador, por ejemplo `https://pit.tudominio.com`. Publica en la raíz del dominio y dirige las solicitudes a `node server/portable.mjs` mediante el proxy HTTPS de tu alojamiento. `HOST` y `PORT` controlan la escucha del servidor. `PIT_DATA_DIR` selecciona dónde guardar los reportes y las capturas. Por defecto se usa `.pit-data` junto a este archivo. Dar acceso público únicamente al servidor HTTP protege el directorio de datos.

**Garajes y feedback**

Cada jugador puede crear un garaje vacío con piezas iniciales o copiar el ejemplo Box OS. Los cambios y los setups se guardan en ese navegador. Para mover un garaje usa **Respaldo** en el sitio de origen e importa el JSON desde **Respaldo** en el nuevo sitio. El formato es compatible con respaldos anteriores de PIT.

El administrador del servidor puede consultar los reportes con `node server/portable.mjs --feedback`. El campo `attachment_path` abre la captura en el mismo dominio. Ese enlace es privado para quien lo reciba. Conserva juntos `feedback.sqlite` y la carpeta `images` al respaldar datos. En la versión alojada en Sites, quien administra el sitio consulta la tabla privada `feedback`.

## Alojamiento, cuentas y comunidad

**Variables de entorno**

| Variable | Para qué sirve |
| --- | --- |
| `PIT_PUBLIC_ORIGIN` | Dirección pública con HTTPS, por ejemplo `https://pit.tudominio.com`. Activa las cookies seguras. |
| `GOOGLE_CLIENT_ID` | ID de cliente OAuth de Google. Sin él, el inicio de sesión se oculta y todo sigue funcionando en el navegador. |
| `PIT_DATA_DIR` | Carpeta persistente con la base SQLite (cuentas, garajes y feedback) y las capturas. |
| `PORT`, `HOST` | Puerto y dirección de escucha. |

**Inicio de sesión con Google.** En Google Cloud Console crea un ID de cliente OAuth de tipo *Aplicación web* y agrega tu dominio en *Orígenes de JavaScript autorizados*. No hace falta URI de redirección. Copia el ID a `GOOGLE_CLIENT_ID`. El servidor verifica cada token con Google, guarda solo nombre, correo y foto, y crea una sesión de 30 días en una cookie `HttpOnly`. El garaje y las fotos de pilotos se sincronizan con la cuenta; cada jugador puede eliminar su cuenta y sus datos desde el menú de la cuenta.

**Donaciones y Discord.** Edita `public/config.js`: agrega tus enlaces en `donations` (PayPal, Ko-fi, Mercado Pago, etc.) y cambia `discord` si el enlace cambia. El botón «Apoyar» abre la ventana de donaciones.

**Con Docker.** `docker build -t pit .` y `docker run -p 8787:8787 -v pit-data:/data --env-file .env pit`. Copia `.env.example` a `.env` y completa los valores.

**Guía de la comunidad.** Las técnicas (flag dropping, salida, boosts, estrategia) están en `public/guide.js`, en español e inglés. Es texto plano: edítalo para agregar o corregir consejos.

## English

In Engineering, Series 12 combines one part per slot at your garage levels. The benchmark is Box OS set 4, recorded at 226 speed, 221 cornering, 142 power unit, 134 qualifying, 2.74 s pit time and 60 overtake mode with a resource cap and Thunderbolt +10%. The search compares catalogue base values for all six metrics. The car table shows the in-game capture, its base equivalent and the suggested car separately.

The preset gives a stat additional weight for each circuit that features it. PIT minimises the weighted sum of squared proportional shortfalls from the reference car. Shorter pit times are better. Equal shortfalls are settled by the greater total weighted margin. In **Engineering → Priorities → Car settings → Rank 1–4**, assign the four stat targets to your preferred attributes, with weights from 4 down to 1. Pit time and overtake mode still count. Your garage and saved setups retain your order.

**Run locally.** Install Node.js 24 or later, unzip the archive and run `node server/portable.mjs` from this folder. Open `http://localhost:8787`. The server uses Node’s built-in modules.

**Host independently.** Use a Node.js host with persistent disk. Set `PIT_PUBLIC_ORIGIN` to the public HTTPS origin, serve at the domain root, and forward HTTPS traffic to the Node service. Use `HOST` and `PORT` to configure the listener and `PIT_DATA_DIR` for the private storage directory. The default is `.pit-data`. Publish only the HTTP service.

**Move your garage.** Export a JSON backup from the original site and import it on the new site. Cars, drivers, stock, saved setups and team settings are stored in the browser. Each player can create a blank garage or start from the Box OS example.

**Read feedback.** Run `node server/portable.mjs --feedback` on the server. Open the returned `attachment_path` on the same origin to view a screenshot. Keep those links private. Back up the SQLite database and the `images` directory together.

Circuit geometry and attribution are in `public/circuit-maps-license.txt`. Font licenses are under `public/fonts`. Use **Sources and methods** inside the app for the game-data references.

## Hosting, accounts and community

Set `PIT_PUBLIC_ORIGIN` (public HTTPS origin), `GOOGLE_CLIENT_ID` (OAuth web client ID; add your domain under *Authorized JavaScript origins*), `PIT_DATA_DIR` (persistent folder with the SQLite database and screenshots), and `PORT`/`HOST`. Without a client ID the sign-in button is hidden and the app keeps working in the browser. Signed-in players sync their garage and driver photos to their account and can delete their account and data from the account menu. Edit `public/config.js` to add donation links and the Discord invite. The community guide lives in `public/guide.js`. A `Dockerfile` and `.env.example` are included.
