CLASS zcl_06_03_lokale_glob_var DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_03_LOKALE_GLOB_VAR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 TYPES c_type TYPE c LENGTH 25.
    TYPES p_type TYPE p LENGTH 3 DECIMALS 2.

    DATA nachname TYPE c_type.
    DATA vorname  TYPE c_type.

    DATA firmenname TYPE c LENGTH 25.

    DATA Flughafen TYPE /dmo/Airport_id.

    flughafen = 'BKK'.

    nachname = 'Breidenbach'.
    vorname = 'Stefan'.


    out->write( vorname && | | && nachname && | | && flughafen ).
  ENDMETHOD.
ENDCLASS.
