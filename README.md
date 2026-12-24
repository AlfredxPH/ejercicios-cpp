# Ejercicios en C++

Soluciones a problemas de [Project Euler](https://projecteuler.net) y de la lista de 99 problemas, en C++20.

> Repositorio **privado**: Project Euler pide no publicar soluciones de los problemas posteriores al 100.

## Estructura

| Carpeta / archivo | Contenido |
|---|---|
| `project-euler/` | Un archivo por problema: `NNN-titulo-corto.cpp` (ej. `001-multiplos-de-3-y-5.cpp`) |
| `99-problemas/` | Un archivo por problema: `PNN-titulo-corto.cpp` (ej. `P01-ultimo-elemento.cpp`) |
| `plantilla.cpp` | Encabezado y esqueleto para empezar un problema nuevo |
| `Makefile` | Compila todo en `bin/` con `-std=c++20 -Wall -Wextra -Wpedantic` |

## Uso

- **VS Code:** `Ctrl+Alt+N` compila y ejecuta el archivo abierto; `F5` lo depura.
- **Terminal:**
  ```bash
  make                                             # compila lo que cambió
  make run P=project-euler/001-multiplos-de-3-y-5  # compila y ejecuta uno
  make clean                                       # borra bin/
  ```
- Para buscar fugas de memoria: `valgrind ./bin/project-euler/001-multiplos-de-3-y-5`

## Números grandes

No se usa GMP: los problemas con números de muchas cifras (13, 16, 20, 25…) se resuelven con una clase propia de enteros grandes.
