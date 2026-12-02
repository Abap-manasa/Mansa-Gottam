CLASS zcl_06_17_interne_tabelle_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_17_INTERNE_TABELLE_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA nummer TYPE i VALUE 1234.
  DATA tabelle TYPE TABLE of i.

  APPEND 1234 TO tabelle.
  APPEND 5678 TO tabelle.
  APPEND 6834 TO tabelle.
  APPEND 2376 TO tabelle.

  out->write( tabelle ).

  ENDMETHOD.
ENDCLASS.
