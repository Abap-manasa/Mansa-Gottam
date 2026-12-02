CLASS zcl_06_09_arith_ausdruck DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_09_ARITH_AUSDRUCK IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 DATA: gv_zahl1 TYPE i,
          gv_zahl2 TYPE i,
          gv_erg   TYPE p LENGTH 16 DECIMALS 2,
          gv_erg2  TYPE p LENGTH 16 DECIMALS 1.

    gv_zahl1 = 5.
    gv_zahl2 = 6.

    gv_erg = gv_zahl1 + gv_zahl2.    " + Addition - Subtraktion * Multiplikation

    out->write( gv_erg ).

    gv_erg = ( gv_zahl1 + gv_zahl2 ) / 3.  " mit Divsion

    out->write( gv_erg ).

    gv_erg = ( 2 * gv_zahl1 +  3 * gv_zahl2 ) / 5.  " Durchschnitt berechnen

    out->write( gv_erg ).

    gv_erg2 = ( gv_zahl1 + gv_zahl2 ) / 3.  " mit Rundung wenn nur 1 Nachkommastelle

    out->write( gv_erg2 ).

  ENDMETHOD.
ENDCLASS.
