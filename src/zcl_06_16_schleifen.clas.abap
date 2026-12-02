CLASS zcl_06_16_schleifen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_16_SCHLEIFEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* DO Schleife mit angegebener Zahl von Iterationen

  DO 50 Times.

    out->write( sy-index ).

  ENDDO.

* DO Schleife mit Abbruch eine logischen Bedingung

DO.
    IF sy-index = 10.
    EXIT.
    ENDIF.
    out->write( sy-index ).
 ENDDO.

* WHILE Schleife

DATA: sek TYPE i.
sek = 10.
WHILE sek > 5.
out->write( sek ).
sek = sek - 1.         " geht auch sek -= 1.
ENDWHILE.


  ENDMETHOD.
ENDCLASS.
