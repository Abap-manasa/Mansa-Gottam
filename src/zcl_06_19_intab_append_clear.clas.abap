CLASS zcl_06_19_intab_append_clear DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_19_INTAB_APPEND_CLEAR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Lokaler Tabellentyp

TYPES tytab TYPE TABLE OF i.

DATA tabelle TYPE tytab.



APPEND 1234 TO tabelle.
APPEND 5678 TO tabelle.
APPEND 2345 TO tabelle.


CLEAR tabelle.

IF tabelle IS INITIAL.
out->write( 'Tabelle ist leer' ).
ENDIF.

* Globalen Tabellen Typ

DATA fluege TYPE /dmo/t_flight.

out->write( tabelle ).

  ENDMETHOD.
ENDCLASS.
