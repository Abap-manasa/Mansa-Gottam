CLASS zcl_06_14_ausnahmeloesung_1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_14_AUSNAHMELOESUNG_1 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


** Erste Ausnahme
*
*    DATA: zaehler  TYPE i VALUE 5,
*          nenner   TYPE i VALUE 0,
*          ergebnis TYPE p.
*
*    ergebnis = zaehler / nenner.      " Ausnahme wird aufgerufen Teilen durch Null
*
*    out->write( ergebnis ).
*
** zweite Ausnahme
*
*     DATA: ziel   Type i,
*           quelle TYPE string VALUE 'Banane'.
*
*          ziel = quelle.
*
*     out->write( '' ).

* Dritte Ausnahme

  DATA: nummer TYPE i,
        zahlen TYPE TABLE OF i.

        CLEAR zahlen.

        nummer = zahlen[ 1 ].

        out->write( nummer ).


  ENDMETHOD.
ENDCLASS.
