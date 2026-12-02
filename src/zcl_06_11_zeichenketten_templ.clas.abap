CLASS zcl_06_11_zeichenketten_templ DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_11_ZEICHENKETTEN_TEMPL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  Formatoption DATE

    DATA: gv_date TYPE d VALUE '20261022'.

    out->write( |{ gv_date }| ).  " =>'20261022, interne Format

    out->write( |{ gv_date DATE = ISO }| ).  " => '2026-10-22, Ausgabe in iso Format

    out->write( |{ gv_date DATE = USER }| ).  " => '10/22/2026,  '22.10.2026

* Formatoption für Zahlen

    DATA gv_number TYPE p LENGTH 3 DECIMALS 2 VALUE '-113.15'.

    out->write( |{ gv_number }| ).

    out->write( |{ gv_number NUMBER = USER }| ).  " '-113.15  oder '-113,15

    out->write( |{ gv_number SIGN = RIGHT }| ).  " '-113.15  oder '-113,15

    out->write( |{ gv_number STYLE = SCIENTIFIC }| ).  " '-1.1315E+02




  ENDMETHOD.
ENDCLASS.
