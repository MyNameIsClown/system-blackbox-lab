# 💡 Pistas

Intenta resolver cada ejercicio antes de mirar aquí. Una pista quemada
demasiado pronto es una habilidad que no llegas a entrenar.

## Nivel 0
- Comando de 3 letras para saber dónde estás: empieza por `p`.
- Para volver a la carpeta anterior sin escribir la ruta: `cd ..`
- Para listar con detalle (permisos, tamaño, fecha): añade `-l` a `ls`.

## Nivel 1
- Los archivos ocultos se ven añadiendo `-a` a `ls -l` → `ls -la`.
- Para leer un archivo de texto entero: `cat nombre_archivo`.

## Nivel 2
- `find <carpeta> -name "*.log"` busca por nombre.
- Para carpetas vacías: `find <carpeta> -type d -empty`.
- Para nombre parcial: usa comodines, `*sospechoso*`.
- Para fecha: la opción de `find` que compara días de modificación es `-mtime`.

## Nivel 3
- `grep "texto" archivo` busca dentro de un archivo.
- Para contar líneas que coinciden en vez de mostrarlas: añade `-c`.
- Para buscar en subcarpetas: añade `-r` (recursivo).
- Para ignorar mayúsculas/minúsculas: añade `-i`.

## Nivel 4
- `ls -l` muestra los permisos como `rwxr-xr-x`. El primer grupo de 3 es el propietario, el segundo el grupo, el tercero "todos".
- El comando para cambiar permisos es `chmod`. Puedes usar números (`chmod 750 archivo`) o letras (`chmod u+x archivo`).
- Para buscar archivos con permiso de escritura para todos: `find . -perm -o+w` (aproximadamente, investiga la sintaxis exacta de tu sistema).

## Nivel 5
- Contar líneas: `wc -l archivo`.
- Extraer una columna separada por espacios: `awk '{print $1}' archivo` o `cut -d' ' -f1`.
- Ordenar y quitar duplicados: `sort` seguido de `uniq`.
- Contar cuántas veces se repite cada valor: `sort archivo | uniq -c | sort -nr`.

## Nivel 6
- Listar el contenido de un `.tar.gz` sin extraer: `tar -tzf archivo.tar.gz`.
- Extraer: `tar -xzf archivo.tar.gz`.
- Decodificar base64: `base64 -d archivo` (o `--decode` según el sistema).

## Reto final
- Editores de texto en terminal: `nano archivo.txt` (más sencillo) o `vim archivo.txt` (más potente, curva de aprendizaje mayor).
- Para guardar y salir en `nano`: `Ctrl+O` (guardar) y `Ctrl+X` (salir).
