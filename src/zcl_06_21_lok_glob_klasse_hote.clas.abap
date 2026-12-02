CLASS zcl_06_21_lok_glob_klasse_hote DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_21_LOK_GLOB_KLASSE_HOTE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA hotel TYPE REF TO lcl_hotel.
DATA hotel2 TYPE REF TO lcl_hotel.
DATA hotel3 TYPE REF TO lcl_hotel.

 hotel = NEW #(  ).
    hotel->name = 'Breidenbach SPA Resort'.
    hotel->beds = 345.
    hotel->pools = 7.

*    hotel2 = hotel.    " hier wird die Adresse Kopiert von 1 nach 2

    hotel2 = NEW #(  ).
    hotel2->name = 'Breidenbach 8 Sterne Hotel'.  " mehrere Instanzen der gleichen Klasse
    hotel2->beds = 645.
    hotel2->pools = 9.

    hotel3 = NEW #( ).  " Im Debugger sind die Attribute dennoch zu sehen

    lcl_hotel=>counter = 1213.

ENDMETHOD.
ENDCLASS.
