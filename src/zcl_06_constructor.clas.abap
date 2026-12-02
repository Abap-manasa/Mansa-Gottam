CLASS zcl_06_constructor DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_CONSTRUCTOR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


DATA connection TYPE REF TO lcl_localconnection.
DATA connections TYPE TABLE OF REF TO lcl_localconnection." local internal table one reference hold more objects




TRY.
connection = NEW #(
    i_carrier_id = 'AA'
    i_connection_id = 0017
    ).
    APPEND connection TO connections.

  CATCH cx_abap_invalid_value.
 out->write( 'Aufruf der Methode fehlgeschlagen' ).
ENDTRY.


TRY.
    connection = NEW #(
    i_carrier_id = 'LH'
    i_connection_id = 0400
    ).
    APPEND connection TO connections.
  CATCH cx_abap_invalid_value.
    out->write( 'Aufruf der Methode fehlgeschlagen' ).
ENDTRY.

TRY.
    connection = NEW #(
    i_carrier_id = 'SQ'
    i_connection_id = 0200
    ).
    APPEND connection TO connections.
  CATCH cx_abap_invalid_value.
    "handle exception
ENDTRY.



LOOP AT connections INTO connection.
out->write( connection->get_output( ) ). " functional Method call and return parameter
ENDLOOP.


ENDMETHOD.
ENDCLASS.
