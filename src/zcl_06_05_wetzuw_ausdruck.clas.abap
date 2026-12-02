CLASS zcl_06_05_wetzuw_ausdruck DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_05_WETZUW_AUSDRUCK IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   TYPES tv_percentage TYPE p LENGTH 3 DECIMALS 2.  " Lokal erstellter Typ deklariert

    DATA: gv_percentage TYPE tv_percentage,          " auf lokalen Typen definiert

          gv_number1    TYPE i VALUE 17,                " Wert 17 zugewiesen
          gv_number2    LIKE gv_number1,                " nur der Typ I zugewiesen von gv_number1 aber nicht der Wert

          gv_city       TYPE c LENGTH 15 VALUE 'Hannover', " lokal erstellter Typ mit Name Hannover
          gv_carrid     TYPE /dmo/airport_id,            " auf globalem Datenelement erstellter Typ
          gv_number3    TYPE i VALUE 3.                 " Weiterer Typ mit zuweisung über Value 3

* Zuordnungsoperator

    gv_percentage = gv_number1 + gv_number3.  " Berechnung zweier Variablen




    out->write( 'Ergebnis' && | | && gv_percentage ).
  ENDMETHOD.
ENDCLASS.
