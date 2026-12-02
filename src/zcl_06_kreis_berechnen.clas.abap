CLASS zcl_06_kreis_berechnen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_KREIS_BERECHNEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA: kreis TYPE f,
        radius TYPE f,
        area TYPE f,
        durch TYPE f.
  radius = 15.

  kreis = lcl_kreisberechnung=>umfang( radius ).
    area  = lcl_kreisberechnung=>flaeche( radius ).
    durch = lcl_kreisberechnung=>durchmesser( radius ).

    out->write( |Radius: { radius }| && | Durchmesser: { durch } | && | Umfang { kreis }| && | Flächeninhalt: { area } | ).


  ENDMETHOD.
ENDCLASS.
