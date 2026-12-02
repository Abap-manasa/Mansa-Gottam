CLASS zcl_06_30_class_construct_hote DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_30_CLASS_CONSTRUCT_HOTE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 DATA name TYPE string.
    DATA rooms TYPE i.
    DATA beds TYPE i.
    DATA pools TYPE i.

    DATA count TYPE string_table.

    DATA hotel TYPE REF TO lcl_hotel.

    DATA hotels TYPE TABLE OF REF TO lcl_hotel.     " Interne Tabelle anlegen

*    lcl_hotel=>get_n_o_hotel(  ).


*    hotel = NEW #(  ).
    TRY.
        hotel = NEW #(
          i_name = 'Hammer Hotel Wellness'   " SET METHODE Eingabe
          i_rooms = 200
          i_beds = 345
          i_pools = 7 ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND hotel TO hotels.


    TRY.
        hotel = NEW #(
          i_name  = 'Breidenbach Riu Hotel Dom REP'
          i_rooms = 230
          i_beds  = 445
          i_pools = 3
        ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND hotel TO hotels.


    TRY.
        hotel = NEW #(
          i_name  = 'Breidenbach 8 Sterne Hotel'
          i_rooms = 320
          i_beds  = 645
          i_pools = 8
        ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND hotel TO hotels.

    TRY.
     hotel = NEW #(
          i_beds = 1230
          i_name = 'Blaubär'
          i_pools = 6
          i_rooms = 0 ).
    CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND hotel TO hotels.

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
