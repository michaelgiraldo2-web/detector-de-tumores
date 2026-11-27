# Detector de tumores

Ejercicio de IS105 (Universidad Tecnológica de Pereira): detector de tumores en una resonancia magnética en tonos de grises, hecho en Racket.

## Qué hace

- La resonancia es un cubo de **100 hojas de 100 x 100**, con números al azar entre 0 y 255 (cada número es un tono de gris).
- Un **punto sospechoso** es un punto cuyo cubito de 3 x 3 x 3 (él y sus 26 vecinos) está todo entre 20 y 40. Los puntos del borde no se analizan.
- Una **línea sospechosa** son 3 o más puntos sospechosos seguidos en una misma fila. Es el indicio de un posible tumor.

Menú del programa:

| Opción | Qué hace |
|---|---|
| 1 | Analiza un punto: muestra su cubito de 27 números y dice si es sospechoso |
| 2 | Dibuja una hoja en tonos de grises, con las líneas sospechosas en rojo |
| 3 | Informe de todas las hojas: líneas y puntos de cada una, y cuál tiene más |
| 0 | Termina el programa |

## Archivos

- `DetectorDeTumores.rkt`: el programa.
- `FuncionPruebaTumor.rkt`: funciones de prueba que crean un tumor a propósito, porque con números al azar casi nunca sale un punto sospechoso. Se pegan en `DetectorDeTumores.rkt`, encima de la parte PROGRAMA.
- `Modelo-3D-Detector.html`: modelo en 3D para explicar el cubo, un punto sospechoso, una línea sospechosa y cómo se ve una hoja dibujada. Se abre en el navegador.

## Cómo correrlo

Abrir `DetectorDeTumores.rkt` en DrRacket (Racket 9.2) y darle **Run**. El menú aparece en la parte de abajo. Después de dibujar una hoja (opción 2), hay que dar clic en la ventana para volver al menú.

Autor: Michael Giraldo Román - IS105 Grupo 08
