;Autor: Ing(c) Michael Giraldo Roman
;Nombre del lenguaje: Racket
;Version del lenguaje: 9.2
;Presentado a: Doctor Ricardo Moreno Laverde
;Universidad Tecnologica de Pereira
;Programa de Ingenieria de Sistemas y Computacion
;Asignatura: IS105 - Grupo 08
;Fecha: 2026-11-27

;Descripcion del programa:
;Detector de tumores en una resonancia magnetica en tonos de grises.
;La resonancia es un cubo de 100 hojas de 100 x 100, con numeros al azar entre 0 y 255.
;Un punto es sospechoso si el y sus 26 vecinos (el cubito de 3 x 3 x 3) estan entre 20 y 40.
;Los puntos del borde del cubo no se analizan.
;Una linea sospechosa son 3 o mas puntos sospechosos seguidos en una misma fila.
;Menu: 1 analiza un punto, 2 dibuja una hoja en tonos de grises con las lineas sospechosas en rojo,
;3 hace el informe de todas las hojas y 0 termina el programa.

#lang racket

(require graphics/graphics)
(open-graphics)



;                         1. CREAR EL CUBO

;CREARFILA
; Que hace: Arma una fila con numeros al azar entre 0 y 255.
(define (CrearFila veces acumulado)
  (if (= veces 0)
      acumulado
      (CrearFila (- veces 1) (vector-append acumulado (vector (random 0 256))))))

;CREARHOJA
; Que hace: Arma una hoja juntando 100 filas.
(define (CrearHoja veces acumulado)
  (if (= veces 0)
      acumulado
      (CrearHoja (- veces 1) (vector-append acumulado (vector (CrearFila 100 (vector)))))))

;CREARCUBO
; Que hace: Arma el cubo juntando 100 hojas.
(define (CrearCubo veces acumulado)
  (if (= veces 0)
      acumulado
      (CrearCubo (- veces 1) (vector-append acumulado (vector (CrearHoja 100 (vector)))))))

;RESONANCIA
; Que hace: Guarda el cubo de 100 x 100 x 100.
(define Resonancia
  (CrearCubo 100 (vector)))

;VALORDE
; Que hace: Da el numero que hay en un punto (hoja, fila, col).
(define (ValorDe hoja fila col)
  (vector-ref (vector-ref (vector-ref Resonancia hoja) fila) col))



;                         2. REVISAR SI UN PUNTO ES SOSPECHOSO

;ENRANGO?
; Que hace: Dice si un numero esta entre 20 y 40.
(define (EnRango? numero)
  (if (and (<= numero 40) (>= numero 20))
      #t
      ;else
      #false))

;INTERNO?
; Que hace: Dice si el punto esta por dentro del cubo (entre 1 y 98), o sea, que no es borde.
(define (Interno? hoja fila col)
  (and (>= hoja 1) (<= hoja 98)
       (>= fila 1) (<= fila 98)
       (>= col 1) (<= col 98)))

;FILA3ENRANGO?
; Que hace: Dice si los 3 numeros de una fila (col - 1, col, col + 1) estan entre 20 y 40.
(define (Fila3EnRango? hoja fila col)
  (and (EnRango? (ValorDe hoja fila (- col 1)))
       (EnRango? (ValorDe hoja fila col))
       (EnRango? (ValorDe hoja fila (+ col 1)))))

;CUADRO3ENRANGO?
; Que hace: Dice si el cuadro de 3 x 3 de una hoja esta todo entre 20 y 40.
(define (Cuadro3EnRango? hoja fila col)
  (and (Fila3EnRango? hoja (- fila 1) col)
       (Fila3EnRango? hoja fila col)
       (Fila3EnRango? hoja (+ fila 1) col)))

;PUNTOSOSPECHOSO?
; Que hace: Dice si un punto es sospechoso: no es borde y el cubito de 3 x 3 x 3 (el punto y sus 26 vecinos) esta todo entre 20 y 40.
(define (PuntoSospechoso? hoja fila col)
  (and (Interno? hoja fila col)
       (Cuadro3EnRango? (- hoja 1) fila col)
       (Cuadro3EnRango? hoja fila col)
       (Cuadro3EnRango? (+ hoja 1) fila col)))



;                         3. OPCION 1: ANALIZAR UN PUNTO

;IMPRIMIRFILA3
; Que hace: Imprime los 3 numeros de una fila (col - 1, col, col + 1).
(define (ImprimirFila3 hoja fila col)
  (printf "~a\t~a\t~a\t~n" (ValorDe hoja fila (- col 1))
                           (ValorDe hoja fila col)
                           (ValorDe hoja fila (+ col 1))))

;IMPRIMIRCUADRO3
; Que hace: Imprime el cuadro de 3 x 3 de una hoja.
(define (ImprimirCuadro3 hoja fila col)
  (begin
    (ImprimirFila3 hoja (- fila 1) col)
    (ImprimirFila3 hoja fila col)
    (ImprimirFila3 hoja (+ fila 1) col)))

;IMPRIMIRCUBITO
; Que hace: Imprime los 3 cuadros de 3 x 3 (hoja de abajo, hoja del punto y hoja de arriba).
(define (ImprimirCubito hoja fila col)
  (begin
    (printf "Hoja inferior: ~a~n" (- hoja 1))
    (ImprimirCuadro3 (- hoja 1) fila col)
    (printf "Hoja intermedia: ~a~n" hoja)
    (ImprimirCuadro3 hoja fila col)
    (printf "Hoja superior: ~a~n" (+ hoja 1))
    (ImprimirCuadro3 (+ hoja 1) fila col)))

;ANALIZARPUNTO
; Que hace: Muestra el cubito de un punto y dice si es sospechoso o no. Si es borde, no lo analiza.
(define (AnalizarPunto hoja fila col)
  (if (Interno? hoja fila col)
      (begin
        (ImprimirCubito hoja fila col)
        (if (PuntoSospechoso? hoja fila col)
            (printf "El punto es sospechoso~n")
            (printf "El punto NO es sospechoso~n")))
      (printf "Ese punto esta en el borde o fuera del cubo, no se analiza~n")))



;                         4. LINEAS Y PUNTOS POR HOJA

;LINEA3SOSPECHOSA?
; Que hace: Dice si hay 3 puntos sospechosos seguidos en una fila, empezando en col.
(define (Linea3Sospechosa? hoja fila col)
  (and (PuntoSospechoso? hoja fila col)
       (PuntoSospechoso? hoja fila (+ col 1))
       (PuntoSospechoso? hoja fila (+ col 2))))

;INICIODELINEA?
; Que hace: Dice si en col empieza una linea sospechosa (el punto de atras no es sospechoso).
;           Asi una linea larga (4 o mas puntos) se cuenta una sola vez.
(define (InicioDeLinea? hoja fila col)
  (and (Linea3Sospechosa? hoja fila col)
       (not (PuntoSospechoso? hoja fila (- col 1)))))

;LINEASENHOJA
; Que hace: Cuenta cuantas lineas sospechosas hay en una hoja.
(define (LineasEnHoja hoja fila col)
  (if (= fila 99)
      0
      (if (= col 97)
          (LineasEnHoja hoja (+ fila 1) 1)
          (+ (if (InicioDeLinea? hoja fila col) 1 0)
             (LineasEnHoja hoja fila (+ col 1))))))

;PUNTOSENHOJA
; Que hace: Cuenta cuantos puntos sospechosos hay en una hoja.
(define (PuntosEnHoja hoja fila col)
  (if (= fila 99)
      0
      (if (= col 99)
          (PuntosEnHoja hoja (+ fila 1) 1)
          (+ (if (PuntoSospechoso? hoja fila col) 1 0)
             (PuntosEnHoja hoja fila (+ col 1))))))



;                         5. OPCION 2: DIBUJAR UNA HOJA

;ENLINEA?
; Que hace: Dice si un punto hace parte de una linea sospechosa (la linea puede empezar en col, col - 1 o col - 2).
(define (EnLinea? hoja fila col)
  (or (Linea3Sospechosa? hoja fila col)
      (Linea3Sospechosa? hoja fila (- col 1))
      (Linea3Sospechosa? hoja fila (- col 2))))

;GRIS
; Que hace: Convierte un numero de 0 a 255 en su tono de gris (0 negro, 255 blanco).
(define (Gris numero)
  (make-rgb (/ numero 255.0) (/ numero 255.0) (/ numero 255.0)))

;COLORDE
; Que hace: Da el color de un punto: rojo si esta en una linea sospechosa, y si no, su gris.
(define (ColorDe hoja fila col)
  (if (EnLinea? hoja fila col)
      (make-rgb 1 0 0)
      (Gris (ValorDe hoja fila col))))

;DIBUJARHOJA
; Que hace: Pinta los 100 x 100 puntos de una hoja, cada uno como un cuadrito de 5 x 5 pixeles.
(define (DibujarHoja ventana hoja fila col)
  (if (= fila 100)
      (void)
      (if (= col 100)
          (DibujarHoja ventana hoja (+ fila 1) 0)
          (begin
            ((draw-solid-rectangle ventana) (make-posn (* col 5) (* fila 5)) 5 5 (ColorDe hoja fila col))
            (DibujarHoja ventana hoja fila (+ col 1))))))

;MOSTRARHOJA
; Que hace: Dibuja la hoja en la ventana, escribe cuantas lineas y puntos tiene y espera un clic para cerrar.
(define (MostrarHoja ventana hoja lineas puntos)
  (begin
    (printf "Hoja ~a: ~a lineas sospechosas y ~a puntos sospechosos~n" hoja lineas puntos)
    (DibujarHoja ventana hoja 0 0)
    ((draw-string ventana) (make-posn 10 520)
                           (string-append "Hoja " (number->string hoja)
                                          " - Lineas: " (number->string lineas)
                                          " - Puntos: " (number->string puntos)))
    ((draw-string ventana) (make-posn 10 545) "Haga clic en la ventana para cerrarla")
    (printf "Haga clic en la ventana para volver al menu~n")
    (get-mouse-click ventana)
    (close-viewport ventana)))

;ANALIZARHOJA
; Que hace: Si la hoja es interna (1 a 98), abre una ventana y la muestra. Si no, avisa que no se analiza.
(define (AnalizarHoja hoja)
  (if (and (>= hoja 1) (<= hoja 98))
      (MostrarHoja (open-viewport (string-append "Hoja " (number->string hoja)) 500 560)
                   hoja
                   (LineasEnHoja hoja 1 1)
                   (PuntosEnHoja hoja 1 1))
      (printf "Esa hoja es exterior o no existe, no se analiza~n")))



;                         6. OPCION 3: INFORME DE TODAS LAS HOJAS

;INFORME
; Que hace: Recorre las hojas de la 1 a la 98 y guarda cual tiene mas lineas y cual mas puntos.
(define (Informe hoja masLineas hojaLineas masPuntos hojaPuntos)
  (if (= hoja 99)
      (FinInforme masLineas hojaLineas masPuntos hojaPuntos)
      (InformeHoja hoja (LineasEnHoja hoja 1 1) (PuntosEnHoja hoja 1 1)
                   masLineas hojaLineas masPuntos hojaPuntos)))

;INFORMEHOJA
; Que hace: Imprime las lineas y puntos de una hoja y sigue con la siguiente, actualizando los maximos.
(define (InformeHoja hoja lineas puntos masLineas hojaLineas masPuntos hojaPuntos)
  (begin
    (printf "Hoja ~a: ~a lineas, ~a puntos~n" hoja lineas puntos)
    (Informe (+ hoja 1)
             (if (> lineas masLineas) lineas masLineas)
             (if (> lineas masLineas) hoja hojaLineas)
             (if (> puntos masPuntos) puntos masPuntos)
             (if (> puntos masPuntos) hoja hojaPuntos))))

;FININFORME
; Que hace: Dice cual hoja tiene mas lineas y cual tiene mas puntos sospechosos.
(define (FinInforme masLineas hojaLineas masPuntos hojaPuntos)
  (begin
    (if (= masLineas 0)
        (printf "Ninguna hoja tiene lineas sospechosas~n")
        (printf "La hoja con mas lineas sospechosas es la ~a (~a lineas)~n" hojaLineas masLineas))
    (if (= masPuntos 0)
        (printf "Ninguna hoja tiene puntos sospechosos~n")
        (printf "La hoja con mas puntos sospechosos es la ~a (~a puntos)~n" hojaPuntos masPuntos))))



;                         7. MENU

;PEDIRNUMERO
; Que hace: Muestra un texto y lee el numero que escribe el usuario.
(define (PedirNumero texto)
  (begin
    (printf "~a: " texto)
    (read)))

;ELEGIROPCION
; Que hace: Hace lo que pide la opcion escogida y vuelve al menu. Con 0 termina.
(define (ElegirOpcion opcion)
  (if (equal? opcion 0)
      (printf "Fin del programa~n")
      (begin
        (if (equal? opcion 1)
            (AnalizarPunto (PedirNumero "Hoja") (PedirNumero "Fila") (PedirNumero "Columna"))
            (if (equal? opcion 2)
                (AnalizarHoja (PedirNumero "Hoja"))
                (if (equal? opcion 3)
                    (Informe 1 0 0 0 0)
                    (printf "Opcion no valida~n"))))
        (Menu))))

;MENU
; Que hace: Muestra las opciones y lee la que escoge el usuario.
(define (Menu)
  (begin
    (printf "~n      DETECTOR DE TUMORES      ~n")
    (printf "1. Analizar un punto~n")
    (printf "2. Analizar una hoja (dibujo)~n")
    (printf "3. Informe de todas las hojas~n")
    (printf "0. Salir~n")
    (printf "Escoja una opcion: ")
    (ElegirOpcion (read))))


;                         PROGRAMA

(Menu)
