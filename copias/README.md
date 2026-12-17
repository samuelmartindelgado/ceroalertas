# Copias que de verdad restauran

Una copia que nunca has restaurado no es una copia, es una esperanza.

Este script hace una copia cifrada con [restic](https://restic.net), revisa el repositorio, la **restaura en una carpeta temporal y la compara** con el original. Si algo no cuadra, termina con error.

Probado el 17/12/2026 en Debian con restic 0.18.0: copia y restauración correctas, y fallo tanto con clave equivocada como con el repositorio dañado a propósito.

## 1. Instalar

```bash
sudo apt install restic
git clone https://github.com/samuelmartindelgado/ceroalertas.git
```

## 2. Crear la clave (una sola vez)

```bash
[ -e ~/.restic-clave ] || (umask 077; openssl rand -base64 24 > ~/.restic-clave)
```

**Guarda una copia de la clave fuera de este equipo.** Sin ella la copia no se puede abrir.

## 3. Copiar y comprobar

```bash
./ceroalertas/copias/copia.sh ~/documentos /media/disco/copias
```

El último mensaje tiene que ser `OK: copia hecha y restauración idéntica`.

## 4. Cada noche

`crontab -e` y añade, con tus rutas:

```cron
0 3 * * * $HOME/ceroalertas/copias/copia.sh $HOME/documentos /media/disco/copias > $HOME/copia.log 2>&1
```

## Lo que conviene saber

- El destino debe estar en **otro disco u otro equipo**. Lo ideal es tener además una copia fuera de casa.
- Para comparar, restaura todo: necesitas espacio libre en `/tmp` del tamaño de la carpeta (o define `TMPDIR`).
- Si los ficheros cambian mientras se copia, la comparación fallará. Programa la copia cuando no se usen. Las bases de datos, expórtalas antes.
- Este script no avisa por sí solo ni borra copias antiguas: revisa `copia.log` y mira `restic forget` cuando crezca.
