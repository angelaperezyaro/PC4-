dir.create("resultados", showWarnings = FALSE, recursive = TRUE)

datos <- read.csv(
  file.path("datos", "practica.csv"),
  stringsAsFactors = FALSE,
  na.strings = c("NA", "ΝΑ", "")
)

names(datos) <- trimws(names(datos))
datos$horas <- as.numeric(datos$horas)
datos$puntaje <- as.numeric(datos$puntaje)

total_recibidos <- nrow(datos)

filas_validas <- !is.na(datos$horas) &
  !is.na(datos$puntaje) &
  datos$horas >= 0 &
  datos$puntaje >= 0 &
  datos$puntaje <= 20

excluidos <- datos[!filas_validas, , drop = FALSE]
analizados <- datos[filas_validas, , drop = FALSE]

cat("Registros recibidos:", total_recibidos, "\n")
cat("Registros analizados:", nrow(analizados), "\n")
cat("Registros excluidos:", paste(excluidos$id, collapse = ", "), "\n")

resumen <- data.frame(
  variable = c("horas", "puntaje"),
  n = c(nrow(analizados), nrow(analizados)),
  media = c(mean(analizados$horas), mean(analizados$puntaje)),
  sd = c(sd(analizados$horas), sd(analizados$puntaje))
)

write.csv(resumen, file.path("resultados", "resumen.csv"), row.names = FALSE)

png(file.path("resultados", "dispersion.png"), width = 800, height = 550, res = 120)
plot(
  analizados$horas,
  analizados$puntaje,
  xlab = "Horas semanales de práctica en R",
  ylab = "Puntaje de evaluación (sobre 20)",
  main = "Horas de práctica en R vs. Puntaje",
  pch = 19,
  xlim = c(0, max(analizados$horas) + 1),
  ylim = c(0, 20)
)
abline(lm(puntaje ~ horas, data = analizados), lty = 2)
dev.off()

prueba_cor <- cor.test(
  analizados$horas,
  analizados$puntaje,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 0.95
)

salida_cor <- c(
  paste("n:", nrow(analizados)),
  paste("r de Pearson:", round(unname(prueba_cor$estimate), 4)),
  paste("Valor p:", format.pval(prueba_cor$p.value, digits = 6)),
  paste(
    "IC 95%:",
    round(prueba_cor$conf.int[1], 4),
    "a",
    round(prueba_cor$conf.int[2], 4)
  )
)

writeLines(salida_cor, file.path("resultados", "correlacion.txt"))
writeLines(capture.output(sessionInfo()), file.path("resultados", "sesion.txt"))