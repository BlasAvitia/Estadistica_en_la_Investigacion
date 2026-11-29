## ANOVA
## BLAS AVITIA ARELLANO
## 2327168


paraje <- read.csv("Datos_Rascon_Anova.csv", header =T)


boxplot(paraje$DAP ~ paraje$Paraje)
range(paraje$EDAD)
range(paraje$DAP)

tapply(paraje$DAP, paraje$Paraje, mean)
tapply(paraje$DAP, paraje$Paraje, var)
tapply(paraje$DAP, paraje$Paraje, sd)
tapply(paraje$DAP, paraje$Paraje, length)

## aov (Analysys of variance)
pa.aov <- aov(paraje$DAP ~ paraje$Paraje)
summary(pa.aov)

## Prueba de Tukey
TukeyHSD(pa.aov)
plot(TukeyHSD(pa.aov))  
