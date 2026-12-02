CLASS zcl_06_fibonacci_series DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_FIBONACCI_SERIES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Fibonacci series value F(n) = F(n-1) + F(n-2)  here n is system index
        DATA output TYPE TABLE OF string.
        CONSTANTS max_count TYPE i VALUE 20.
        DATA Numbers TYPE TABLE OF i.



        DO max_count TIMES.

        CASE sy-index.
         WHEN 1.
         APPEND 0 TO Numbers.
         WHEN 2.
          APPEND 1 TO Numbers.

          WHEN OTHERS." Die ersten beiden zahlen sind gesetzt, jetzt die Berechnung

          APPEND Numbers[ sy-index - 2 ] + Numbers[ sy-index - 1 ] TO Numbers.
          ENDCASE.

        ENDDO.

        DATA(counter) = 0.
        LOOP AT Numbers into DATA(FIBO).
        counter += 1.

        APPEND |{ counter Width = 4 } : { FIBO width = 10  ALIGN = RIGHT  } | TO output.

        out->write( EXPORTING data = output name = |Die erste { max_count } Fibonacci Zahlen | ).


        ENDLOOP..

  ENDMETHOD.
ENDCLASS.
