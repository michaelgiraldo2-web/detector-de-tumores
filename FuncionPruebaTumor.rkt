;PONER30
; Que hace: Pone el numero 30 en un punto del cubo.
(define (Poner30 hoja fila col)
  (vector-set! (vector-ref (vector-ref Resonancia hoja) fila) col 30))

;LLENARFILA
; Que hace: Pone 30 en una fila, desde col hasta la columna "hasta".
(define (LlenarFila hoja fila col hasta)
  (if (> col hasta)
      (void)
      (begin
        (Poner30 hoja fila col)
        (LlenarFila hoja fila (+ col 1) hasta))))

;LLENARCUADRO
; Que hace: Llena 3 filas de una hoja (fila - 1, fila, fila + 1), desde col - 1 hasta col + 3.
(define (LlenarCuadro hoja fila col)
  (begin
    (LlenarFila hoja (- fila 1) (- col 1) (+ col 3))
    (LlenarFila hoja fila (- col 1) (+ col 3))
    (LlenarFila hoja (+ fila 1) (- col 1) (+ col 3))))

;CREARTUMOR
; Que hace: Llena 3 hojas (hoja - 1, hoja, hoja + 1) para que salga una linea sospechosa de 3 puntos.
(define (CrearTumor hoja fila col)
  (begin
    (LlenarCuadro (- hoja 1) fila col)
    (LlenarCuadro hoja fila col)
    (LlenarCuadro (+ hoja 1) fila col)))

;LLAMADO: crea un tumor en la hoja 50, fila 50, empezando en la col 50.
(CrearTumor 50 50 50)
