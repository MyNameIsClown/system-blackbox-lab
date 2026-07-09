# 🕵️ System Blackbox — Laboratorio de iniciación a Linux para ciberseguridad

## La historia

Es tu primer día como **analista SOC junior** en una pequeña empresa. Esta madrugada
saltó una alerta: alguien ha estado haciendo cosas raras en `blackbox-srv01`, el
servidor interno del departamento de facturación.

Tu jefa te ha dado acceso a una **copia exacta del servidor** (la carpeta
`sistema_comprometido/`) para que investigues qué ha pasado, sin ningún riesgo:
no es un servidor real, no hay nada peligroso dentro, todo el contenido "malicioso"
es texto de mentira pensado para que practiques.

Tu única herramienta de trabajo va a ser **la terminal**. Nada de doble clic,
nada de exploradores de archivos: todo con comandos.

## ¿Por qué así?

Porque en ciberseguridad, tarde o temprano, vas a tener que moverte por un
sistema Linux sin interfaz gráfica, buscar una aguja en un pajar de logs, y
saber leer permisos de archivos de un vistazo. Este laboratorio no te enseña
"comandos sueltos": te mete en una investigación real donde cada comando tiene
un propósito.

## Qué vas a encontrar dentro de `sistema_comprometido/`

Una estructura que imita un Linux real:

```
sistema_comprometido/
├── etc/            → configuración del sistema (usuarios, ssh, nginx, cron)
├── var/log/         → logs de acceso, autenticación y del servidor web
├── var/www/        → la web que aloja el servidor (y una sorpresa en /uploads)
├── var/mail/       → el correo del administrador
├── home/           → carpetas personales de ana.torres, carlos.dev e invitado
├── opt/            → scripts de administración (uno de ellos... no debería estar ahí)
├── tmp/            → basura temporal, y algo escondido
├── mnt/            → evidencias de un USB "analizado forense"
└── backups/        → copias de seguridad, una de ellas contiene el informe final
```

Vas a encontrar de todo un poco: archivos de texto, `.md`, `.csv`, `.log`,
código Python y Bash, un `.tar.gz` real, un enlace simbólico, carpetas vacías,
archivos ocultos (los que empiezan por `.`), un archivo con espacios en el
nombre, y algunos permisos rotos a propósito.

## Cómo usarlo

1. Abre una terminal Linux (o WSL / Git Bash en Windows) en esta carpeta.
2. Abre **`EJERCICIOS.md`** y ve resolviendo los retos en orden — están pensados
   para ir de menos a más, como si fueras subiendo de nivel.
3. Si te atascas, `PISTAS.md` tiene una pista por ejercicio (intenta no mirarla
   antes de sudar un poco).
4. No hace falta que memorices nada. La idea es que, para cuando termines,
   muevas las manos por la terminal sin pensar.

## Aviso importante

Todo lo que parece "malicioso" en este laboratorio (el script de cron, el
supuesto webshell, las contraseñas, los correos de phishing) es **contenido
de texto inofensivo**, creado únicamente para que practiques buscarlo y
reconocerlo. No ejecuta nada, no ataca nada, no es un exploit real.

¿Listo/a? Abre `EJERCICIOS.md` y empieza la investigación. 🔎
