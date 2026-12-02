CLASS zcl_06_29_view_privat_attr_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_29_VIEW_PRIVAT_ATTR_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



    DATA connection TYPE REF TO lcl_localconnection.

    DATA connections TYPE TABLE OF REF TO lcl_localconnection.

    connection = NEW #(  ).

    TRY.
        connection->set_attributes(
          i_carrier_id    = 'LH'
          i_connection_id = 0400
        ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND connection TO connections.

*    connection->carrier_id = 'HH'.   " Wenn kein READ-ONLY oder kein Privat kann ich hier einfach die Attribute ändern
*    connection->connection_id = '0815'. " Jetzt funktionier es nicht mehr der Zugriff auf die Attribute

    connection = NEW #(  ).
    TRY.
        connection->set_attributes(
          i_carrier_id    = 'AA'
          i_connection_id = 0017
        ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND connection TO connections.

    connection = NEW #(  ).
    TRY.
        connection->set_attributes(
          i_carrier_id    = 'SQ'
          i_connection_id = 0001
        ).
      CATCH cx_abap_invalid_value.
        out->write( 'Aufruf der Methode fehlgeschlagen' ).
    ENDTRY.

    APPEND connection TO connections.

    LOOP AT connections INTO connection.

    out->write( connection->get_output( ) ).

    ENDLOOP.


ENDMETHOD.
ENDCLASS.
