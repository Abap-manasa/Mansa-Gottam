CLASS zcl_06_20_intab_append_clear2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_20_INTAB_APPEND_CLEAR2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Lokaler Tabellentyp

  TYPES tytab TYPE TABLE OF i.

  DATA tabelle TYPE tytab.  " Das ist jetzt eine interne tabelle vom lokalen Deklarierten Tabellentyp


* Tabellen Typ auf globaler Datenbantabelle als Zeilen

  DATA tt_fluege TYPE TABLE OF /dmo/flight.

  DATA tt_flueg TYPE /dmo/t_flight.                  " Interne Tabelle auf globalen Tabelletyp.

  DATA zahl TYPE i.      " Variable

  zahl = 23456.

  APPEND zahl TO tabelle.

  zahl = 56789.

  APPEND zahl TO tabelle.

  zahl = 67843.

  APPEND zahl TO tabelle.

  zahl = 93458.

  APPEND zahl TO tabelle.

  APPEND 2 + Zahl to tabelle.       " Variable Zahl wird 2 mal berechnet

** Hier Einzelsatz über den Index gelesen

*  out->write( tabelle[ 3 ] ).

  READ TABLE tabelle with key table_line = 56789 INTO zahl.

  IF sy-subrc = 0.
  out->write( |Gefunden an Position: { sy-tabix }| ).
  ENDIF.

*  clear tabelle.

  IF tabelle IS INITIAL.
    out->write( 'Tabelle ist leer' ).
  ENDIF.

 out->write( '----------------------------------------------------------' ).

* LOOP AT tabelle INTO zahl.       "Schleife mit explizierter Deklaration
*
*   out->write( |Index: { sy-tabix }, Wert: { zahl }| ).
*
* ENDLOOP.

*out->write( '----------------------------------------------------------' ).
*
  LOOP AT tabelle INTO DATA(number).       "Schleife mit inline Deklaration

   out->write( |Index: { sy-tabix }, Wert: { number }| ).

 ENDLOOP.



  ENDMETHOD.
ENDCLASS.
