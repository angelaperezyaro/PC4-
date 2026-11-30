# PC4-
# Práctica Calificada - Sistematización y Métodos Estadísticos

## 1. Propósito y procedencia de los datos
Este proyecto analiza si las horas semanales de práctica en R se asocian con el puntaje obtenido en una evaluación de estadística (sobre 20). Se utiliza un conjunto de datos simulado de 11 estudiantes guardado en `datos/practica.csv` con fines académicos y reproducibles[cite: 1, 2].

## 2. Estructura del proyecto
- `PC4.Rproj`: archivo de proyecto de RStudio que fija la raíz del repositorio[cite: 2, 8].
- `analisis.R`: importa `datos/practica.csv` con ruta relativa, verifica identificadores, columnas y rangos (`horas >= 0` y `puntaje` de `0` a `20`), excluye registros incompletos y genera los archivos de salida en `resultados/`.
- `datos/practica.csv`: archivo original con los 11 registros simulados (`E01` a `E11`)[cite: 1, 2].
- `.gitignore`: ignora archivos locales de RStudio y la carpeta `resultados/`, que debe regenerarse al ejecutar el script[cite: 2].
- `README.md`: documenta el proyecto, los resultados, la verificación en Git/RStudio y la respuesta individual[cite: 1, 2].

## 3. Manejo de valores faltantes y validación
- Se reciben **11 registros** (`E01` a `E11`)[cite: 1, 2].
- Se exige que `horas >= 0` y `puntaje` esté entre `0` y `20` con pares completos[cite: 2].
- Se excluye **1 registro** (`E11`, por presentar `NA` en `puntaje`) y se analizan **10 registros** (`n = 10`)[cite: 1, 2].

## 4. Requisitos y pasos para reproducir el análisis
1. Tener instalado R y RStudio con Git activado y configurado[cite: 1].
2. Clonar el repositorio desde GitHub (`File > New Project > Version Control > Git`) y abrir el archivo `.Rproj` en la raíz[cite: 1, 2].
3. Iniciar una sesión limpia de R y ejecutar en la consola: `source("analisis.R")`[cite: 2].
4. Verificar que se regeneren en `resultados/`: `resumen.csv`, `dispersion.png`, `correlacion.txt` y `sesion.txt`[cite: 2].

## 5. Resultados e interpretación estadística
- **Descriptivos (`n = 10`):** la variable `horas` presenta media muestral de `5.50` y desviación estándar muestral de `3.03`; `puntaje` presenta media muestral de `15.50` y desviación estándar muestral de `2.80`[cite: 2].
- **Correlación de Pearson (prueba bilateral, alfa = 0.05):** se observa una relación lineal positiva muy fuerte entre las horas semanales de práctica en R y el puntaje obtenido (`r` cercano a `0.977`, con valor `p` menor a `0.05`)[cite: 2].
- **Alcance y limitaciones:** se rechaza la hipótesis nula de correlación poblacional cero en la muestra analizada, pero al tratarse de un conjunto simulado y pequeño (`n = 10`), este resultado no demuestra causalidad ni debe generalizarse sin cautela a toda la población[cite: 1, 2].

## 6. Verificación de Git, ramas y reproducibilidad
- **Autora:** [Tu nombre completo][cite: 2].
- **Activación y verificación:** activé Git en `Tools > Global Options > Git/SVN`, comprobé `git --version` en la pestaña Terminal, configuré mi nombre y correo y cloné el repositorio en RStudio[cite: 1].
- **Evidencia de pestaña Git y rama activa:** [indicar captura o evidencia sin mostrar credenciales][cite: 1].
- **Ramas y Pull Requests:** trabajé en ramas hacia `main`, realizando commits descriptivos, abriendo Pull Requests y registrando observaciones técnicas (verificación de rutas relativas, exclusión de `E11` por `NA` y exclusión de `resultados/` mediante `.gitignore`) antes de fusionar en `main`[cite: 2].
- **Commit reproducido en clon limpio:** `[hash_del_commit_comprobado]` (`n = 10`, `r` obtenido)[cite: 2].
- **Commit final en `main`:** `[hash_del_commit_final_en_main]`[cite: 2].

## 7. Respuesta individual — [Tu nombre completo]
1. **Repetir con mismos datos vs. estudiar con datos nuevos:** Para repetir el análisis con los mismos datos se necesitan el script reproducible (`analisis.R`), los datos originales (`datos/practica.csv`), los pasos documentados usando rutas relativas en un proyecto limpio y el registro del entorno (`sessionInfo()`)[cite: 2]. Para estudiar la misma pregunta con datos nuevos, se requiere un nuevo archivo con la misma estructura y reglas de validación (`horas >= 0`, `puntaje` de `0` a `20`), revisar los registros excluidos o faltantes y reinterpretar los hallazgos considerando el nuevo tamaño muestral y contexto[cite: 1, 2].
2. **Diferencia entre commit y pull request y rol de la revisión:** Un `commit` guarda una instantánea de cambios en el historial de una rama, mientras que un `pull request` propone integrar los cambios de una rama hacia otra (como `main`) y permite revisarlos antes de fusionar[cite: 2]. La revisión ayuda a detectar fallos concretos de reproducibilidad, como rutas absolutas de otra computadora, carpetas de salida que no se crean automáticamente o archivos generados (`resultados/`) subidos por error en vez de regenerarse al ejecutar el script[cite: 2].