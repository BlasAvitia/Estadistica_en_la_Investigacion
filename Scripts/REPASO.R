## Blas Avitia Arellano
## 2327168
## 27/10/2026

## Objetivo 
## Realizar la prueba de "t" student para una muestra de datos. lo cual permite evaluar si la media de una población puede cosniderarse estadísticamente igual a un valor de referencia

## HIPÓTESIS
## Hipótesis nula (H0): No existe diferencia significativa en los diámetros d elos árboles analizados.
## Hipótesis alterna (H1): Existen diferencias significativas en los diámetros de los árboles con respecto a la media.

## PRUEBAS
## Se realizará una prueba de dos colas porque se espera que H0: µ=µ.

## EJERCICIO 3.1

## Los datos utilizados ene este ejercicio proceden del libro Introductory probability & statistic applications for forestry & natural sciences de Kosak et al. (2008).
## El Cuadro 1 presenta una muestra de un inventario forestal realizado en 50 árboles, en el cual se registraron siete variables. Para este ejercicio se utilizó la variable Diámetro, que representa el diámetro de los árboles de un rodal de bosque templado.

## A partir de registros históricos del área, se considera que el diámetro medio de referencia es de 16.5 cm.

## Se desea determinar si el diámetro medio de los árboles de la muestra difiere significativamente de 16.5 cm.

## Importación de los datos. Utilice el siguiente código para importar directamente en R los datos del inventario forestal almacenados en el repositorio de GitHub. Una vez importados, revise las primeras observaciones y la estructura del conjunto de datos antes de iniciar el análisis estadístico.

## URL de los datos
url <- paste0("https://raw.githubusercontent.com/mgtagle/",
              "Estadistica_Investigacion_2026/refs/heads/main/", 
              "Datos/Crudos/cuadro1.csv")

## Importar los datos directamente desde GitHub
cuadro1 <- read.csv(url, header = TRUE)

## Revisar los datos
head(cuadro1)

str(cuadro1)

## Calcular la media
mean(cuadro1$Diametro)

## Obtener Desviación Estándar
sd(cuadro1$Diametro)

## Realizar prueba de t student de dos colas
t.test(cuadro1$Diametro, mu = 16.5, alternative = "two.sided")


## Identificar los resultados
## Estadístico de t=-1.547
## Grados de Libertad=49
## valor de p=0.1283
## Media de la muestra m=15.794
## Intervalo de confianza al 95%=14.87689-16.71111
## Con α =0.05 indicar si se rechaza o no la H0
## NO SE RECHAZA LA HI´PÓTESIS NULA (H0)

## CONCLUSIÓN
## De acuerdo con los datos analizados, no existe diferencia estadísticamente significativa, entre el diámetro medio de referencia de 16.5 cm y lamedia de la muestra de 15.794. El valor de referencia se encuentra dentro del rango de 14.87 cm y 16.71 cm, con un intervalo de confianza del 95%. 

## Preguntas de reflexión
## ¿El intervalo de confianza del 95% contiene el valor de referecnia de 16.5 cms?
## Si, se encuentra dentro del rango de 14.87 y 16.71.

## ¿Cómo se relaciona este resultado con la desición obtenida mediante el valor de p?
## Aunque la media obtenida de la muestra fue de 15.79 cms, la prueba estadística nos arroja un valor de p=0.1283 que es mayor a 0.05, demuestra que el valor puede ser atribuible a la al azar.

## Ejercicio 3.2

## Una empresa comercializa alimento para venados en costales cuyo contenido neto de declarado es de 80 kg.
## Un consumidor sospecha que, en promedio, los costales pesan menos de los 80 kg anunciados.

## Para evaluar esta afirmación, se seleccionaron aleatoriamente y pesaron con presición 44 costales. Se desea detemrinar si existe diferencia estasística suficiente para concluir que el peso neto de los costales es menor de 80 kg, utilizando un nivel de significancia de:
## El plantemiento de la Hipótesis es:

## H0: µ=80
## H1: µ<80

## En este caso se utiliza una prueba unilateral de cola izquierda, porque la pregunta de investigación establece explícitamente que se desea determinar si la media es menor que 80 kg.

## Ingresar los datos en R
costal <- c(87.7, 80.01, 77.28, 78.76, 81.52, 74.2, 80.71, 79.5, 77.87, 81.94, 80.7, 82.32, 75.78, 80.19, 83.91, 79.4, 77.52, 77.62, 81.4, 74.89, 82.95, 73.59, 77.92, 77.18, 79.83, 81.23, 79.28, 78.44, 79.01, 80.47, 76.23, 78.89, 77.14, 69.94, 78.54, 79.7, 82.45, 77.29, 75.52, 77.21, 75.99, 81.94, 80.41, 77.7)

## Actividades
## Explique con sus propias palabras que significan H0 y H1
## La hipótesis nula H0, nos indica que la media del peso del costal es igual al peso declarado 80 kg, y la Hipótesis alterna H1 indica que el valor de la media es menor a 80 kg.

## ¿Por qué corresponde utilizar una prueba de una sola cola?
## Porque se requiere conocer si el valor de la media del peso calculado es menor al precio declarado 80 kg.


## Calcule la media y la desviación estandar de los 44 costales

mean(costal)

sd(costal)

## Realice la prueba de t student para la muestra

t.test(costal, mu = 80, alternative = "less")

## estadísitico t=-2.3644
## Grados de Libertad 43
## valor de p=0.01132
## media observada x=78.91068
## Compare el valor de p con α=0.05; el valor de p está por debajo del valor de α


## CONCLUSIÓN
## De acuerdo con el valor de p(0.1132), es menor que el valor de significancia de α=0.05, se rechaza la Hipótesis nula H0.
## Esto indica que existe diferencia estadísitca suficiente para concluir que la media de los pesos de los costales es significativamente menor (78.91068), que el peso declarado en el empaque del alimento.


