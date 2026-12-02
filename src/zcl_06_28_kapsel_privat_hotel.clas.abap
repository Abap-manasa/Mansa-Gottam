CLASS zcl_06_28_kapsel_privat_hotel DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_28_KAPSEL_PRIVAT_HOTEL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA name TYPE string.
    DATA rooms TYPE i.
    DATA beds TYPE i.
    DATA pools TYPE i.

    DATA count TYPE string_table.

    DATA hotel TYPE REF TO lcl_hotel.

    DATA hotels TYPE TABLE OF REF TO lcl_hotel.     " Interne Tabelle anlegen


    hotel = NEW #(  ).      " Daran Denken NEW #(  ). zuerst sonst Nullreferenz
    TRY.
        hotel->set_attributes(
           EXPORTING                  " Bei Methoden mit Importing Paramtern
                i_name = 'Hammer Hotel Wellness'   " SET METHODE Eingabe
                i_rooms = 200
                i_beds = 345
                i_pools = 7 ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND hotel TO hotels.


    hotel = NEW #( ).  " Im Debugger sind die Attribute dennoch zu sehen
    TRY.
        hotel->set_attributes(              " Wenn nur Importing Parameter kann Exporting weggelassen werden
          i_name  = 'Breidenbach Riu Hotel Dom REP'
          i_rooms = 230
          i_beds  = 445
          i_pools = 3
        ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND hotel TO hotels.

    hotel = NEW #(  ).
    TRY.
        hotel->set_attributes(
          i_name  = 'Breidenbach 8 Sterne Hotel'
          i_rooms = 320
          i_beds  = 645
          i_pools = 8
        ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND hotel TO hotels.


*    hotel = NEW #(  ).
*          hotel->name  = 'Superhotel in Winterspa'.
*          hotel->rooms = 234.
*          hotel->beds  = 457.
*          hotel->pools = 9.


*    APPEND hotel TO hotels.



    LOOP AT hotels INTO hotel.

      hotel->get_attributes(      " GET Methode erhalten
        IMPORTING
          e_name  = name
          e_rooms = rooms
          e_beds  = beds
          e_pools = pools
      ).

      out->write( |Hotel { name } | && | 'Anzahl der Zimmer' { rooms }| && | 'Anzahl der Betten' { beds }| && | 'Anzahl der Pools' { pools } | ).

    ENDLOOP.

    count = lcl_hotel=>get_n_o_hotel(  ).
    out->write( count ).

ENDMETHOD.
ENDCLASS.
