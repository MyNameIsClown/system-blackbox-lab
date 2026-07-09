# 🧪 Ejercicios — Investigación en blackbox-srv01

Resuelve los niveles en orden. Cada uno se apoya en el anterior. Antes de
empezar, abre una terminal y sitúate dentro de la carpeta `sistema_comprometido/`.

No hace falta que sepas ningún comando de antemano — cada nivel te dice qué
comando vas a necesitar. Búscalo, pruébalo, rómpelo, y vuelve a intentarlo.
Así se aprende Linux.

---

## Nivel 0 — Ubicarte en el terreno

**Objetivo:** moverte por carpetas sin perderte.

1. Averigua en qué carpeta estás ahora mismo (pista: el comando es de 3 letras).
2. Entra en `sistema_comprometido/` y lista lo que hay dentro.
3. Entra en `etc/` y vuelve atrás, a la carpeta anterior, sin escribir la ruta completa.
4. Lista el contenido de `home/` mostrando también el tamaño, permisos y fecha de cada archivo.

✅ **Lo consigues si:** puedes decir cuántas carpetas de usuario hay dentro de `home/` sin usar el ratón.

---

## Nivel 1 — Lo que no se ve a simple vista

**Objetivo:** descubrir archivos y carpetas ocultos (los que empiezan por `.`).

1. Entra en `home/ana.torres/` y lista el contenido normal. ¿Ves algún archivo de historial de comandos? (no debería aparecer todavía)
2. Ahora usa la opción que muestra **también los archivos ocultos**. ¿Qué aparece que antes no se veía?
3. Investiga qué contiene su historial de bash (`.bash_history`). ¿Qué comandos ejecutó Ana recientemente?
4. Hay una carpeta oculta llamada `.secretos`. Entra y lee lo que hay dentro. Vas a encontrar tu primera **FLAG**.

✅ **Lo consigues si:** encuentras la primera flag: `FLAG{contrasenas_en_texto_plano}` y entiendes por qué es un problema de seguridad guardar contraseñas así.

---

## Nivel 2 — Buscar sin mirar carpeta por carpeta

**Objetivo:** usar `find` para localizar archivos por nombre, tipo o fecha, sin tener que entrar manualmente en cada carpeta.

1. Desde `sistema_comprometido/`, busca **todos** los archivos que terminen en `.log` en cualquier subcarpeta.
2. Busca todas las carpetas (no archivos) que estén completamente vacías.
3. Busca cualquier archivo cuyo nombre contenga la palabra `sospechoso`.
4. Busca todos los archivos modificados en los últimos 2 días (dentro del laboratorio, todo se creó hoy, así que deberían salir casi todos — pruébalo igualmente para aprender la sintaxis).

✅ **Lo consigues si:** localizas el archivo `cron_sospechoso.sh` sin haber entrado manualmente en `opt/`.

---

## Nivel 3 — Grep: la navaja suiza de todo analista

**Objetivo:** buscar texto dentro de archivos, no solo nombres de archivo.

1. Dentro de `var/log/auth.log`, busca todas las líneas que contengan la palabra `Failed`. ¿Cuántas hay aproximadamente?
2. Ahora busca, en ese mismo archivo, todas las líneas que mencionen la IP `203.0.113.77`.
3. Busca en **todos los archivos** de `sistema_comprometido/` (de forma recursiva) la palabra `FLAG`. Deberían aparecer varias.
4. Busca, ignorando mayúsculas/minúsculas, la palabra `contrasena` en toda la carpeta `home/`.

✅ **Lo consigues si:** encuentras al menos 3 flags distintas solo con `grep -r`.

---

## Nivel 4 — Permisos: quién puede hacer qué

**Objetivo:** leer y corregir permisos de archivos.

1. Lista con detalle el contenido de `opt/herramientas_admin/`. Fíjate en la columna de permisos de cada script.
2. Uno de los scripts (`cron_sospechoso.sh`) tiene permisos **777** (todo el mundo puede leer, escribir y ejecutar). Explica con tus palabras por qué eso es peligroso en un servidor real.
3. Corrige ese permiso para que solo el propietario pueda leer, escribir y ejecutar, y nadie más pueda escribir.
4. El script `monitor.sh` no tiene permiso de ejecución. Dáselo, solo al propietario.
5. Busca, usando `find`, si queda algún archivo en toda la carpeta con permisos de escritura para "todos" (permisos tipo `777` o similar).

✅ **Lo consigues si:** `cron_sospechoso.sh` deja de tener permisos abiertos a todo el mundo, y sabes explicar qué significan `rwx`, `r-x` y `---`.

---

## Nivel 5 — Extraer conclusiones de los logs

**Objetivo:** combinar comandos para sacar estadísticas de los logs (esto es lo que hace un SOC de verdad todo el día).

1. Cuenta cuántas líneas tiene `var/log/nginx/access.log`.
2. De ese mismo archivo, extrae solo las direcciones IP (primer campo de cada línea) y muéstralas ordenadas sin repetidos.
3. En `mnt/usb_forense/evidencias/evidencia_01.csv`, cuenta cuántas veces aparece la palabra `FAILED`.
4. Averigua cuál es la IP que más veces aparece en `var/log/auth.log`. (pista: vas a necesitar encadenar varios comandos con `|`)

✅ **Lo consigues si:** identificas `203.0.113.77` como la IP más repetida y sospechosa del incidente.

---

## Nivel 6 — Comprimir y descomprimir

**Objetivo:** trabajar con archivos `.tar.gz`, muy comunes en backups y en exfiltración de datos.

1. Ve a `backups/` y averigua qué contiene `backup_2024-11-02.tar.gz` **sin descomprimirlo todavía** (existe una opción para "listar" el contenido de un tar).
2. Descomprime el archivo dentro de la misma carpeta `backups/`.
3. Dentro va a aparecer una carpeta `informe_final/`. Léete `resumen.txt` y `LEEME.txt`.
4. Vas a encontrar un archivo `flag_final.b64`. Su contenido está codificado en Base64. Averigua qué comando lo decodifica y descubre la flag final.

✅ **Lo consigues si:** obtienes la flag final: `FLAG{investigacion_completada_bienvenido_a_linux}`.

---

## 🏁 Reto final (opcional, para nota) — El informe del incidente

Ahora que has investigado todo el sistema, escribe (con `nano`, `vim` o el editor
que prefieras, **desde la terminal**) un archivo `informe_incidente.txt` dentro de
`sistema_comprometido/` que resuma, en tus propias palabras:

- Por dónde entró el atacante (pista: mira `access.log` y las cargas al formulario de `/uploads/`).
- Cómo consiguió acceso por SSH (pista: `auth.log`).
- Qué hizo una vez dentro (pista: `cron_sospechoso.sh` y `.oculto_9f2a`).
- Qué recomendarías cambiar para que esto no vuelva a pasar (contraseñas en texto plano, permisos 777, subida de archivos sin validar, etc.)

No hace falta que sea perfecto: la idea es que uses la terminal de principio a fin,
sin salir de ella para "consultar tus notas" en otro sitio.

---

## Resumen de todas las flags

| Flag | Dónde se encuentra |
|---|---|
| `FLAG{contrasenas_en_texto_plano}` | `home/ana.torres/.secretos/notas_privadas.txt` |
| `FLAG{fuerza_bruta_detectada}` | `var/log/auth.log` |
| `FLAG{web_shell_encontrada}` | `var/log/nginx/access.log` |
| `FLAG{persistencia_backdoor}` | `var/www/html/uploads/.webshell_sospechoso.php.txt` |
| `FLAG{tarea_cron_maliciosa}` | `opt/herramientas_admin/cron_sospechoso.sh` |
| `FLAG{datos_robados}` | `tmp/.oculto_9f2a/datos_extraidos.txt` |
| `FLAG{investigacion_completada_bienvenido_a_linux}` | dentro de `backups/backup_2024-11-02.tar.gz` (codificada en base64) |

Si al terminar tienes las 7 flags, has practicado sin darte cuenta: navegación,
archivos ocultos, `find`, `grep`, permisos, procesamiento de texto y compresión.
Eso es, literalmente, el pan de cada día de un analista de ciberseguridad junior.
