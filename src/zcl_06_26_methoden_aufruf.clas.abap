CLASS zcl_06_26_methoden_aufruf DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_26_methoden_aufruf IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA carrier_id TYPE /dmo/carrier_id.

    DATA connection_id TYPE /dmo/connection_id.

    DATA connection TYPE REF TO lcl_localconnection.

    DATA connections TYPE TABLE OF REF TO lcl_localconnection.

    connection = NEW #(  ).

    connection->set_attributes(
      i_carrier_id    = 'LH'
      i_connection_id = 0400
    ).

    APPEND connection TO connections.

    connection = NEW #(  ).
    connection->set_attributes(
      i_carrier_id    = 'AA'
      i_connection_id = 0017
    ).

    APPEND connection TO connections.

    connection = NEW #(  ).
    connection->set_attributes(
      i_carrier_id    = 'SQ'
      i_connection_id = 0001
    ).

    APPEND connection TO connections.

    LOOP AT connections INTO connection.
      connection->get_attributes(
        IMPORTING
          e_carrier_id    = carrier_id
          e_connection_id = connection_id ).
      out->write( |Flug Verbindungen { carrier_id } { connection_id } | ).
    ENDLOOP.


ENDMETHOD.
ENDCLASS.
