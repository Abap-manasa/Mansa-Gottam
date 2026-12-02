CLASS zcl_06_22_mehr_intabinst_hotel DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_22_MEHR_INTABINST_HOTEL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA hotel TYPE REF TO lcl_hotel.
    DATA hotel2 TYPE REF TO lcl_hotel.
    DATA hotel3 TYPE REF TO lcl_hotel.

    DATA hotels TYPE TABLE OF REF TO lcl_hotel.


    hotel = NEW #(  ).
    hotel->name = 'Breidenbach SPA Resort'.
    hotel->rooms = 200.
    hotel->beds = 345.
    hotel->pools = 7.

    APPEND hotel to hotels.

    hotel2 = hotel.    " hier wird die Adresse Kopiert von 1 nach 2

    APPEND hotel2 to hotels.

    hotel = NEW #(  ).
    hotel->name = 'Breidenbach 8 Sterne Hotel'.  " mehrere Instanzen der gleichen Klasse
    hotel->rooms = 320.
    hotel->beds = 645.
    hotel->pools = 9.

    APPEND hotel to hotels.

    hotel = NEW #( ).  " Im Debugger sind die Attribute dennoch zu sehen
    hotel->name = 'Breidenbach Riu Hotel Dom REP'.  " mehrere Instanzen der gleichen Klasse
    hotel->rooms = 230.
    hotel->beds = 445.
    hotel->pools = 3.

    APPEND hotel to hotels.


    out->write( hotels ).

ENDMETHOD.
ENDCLASS.
