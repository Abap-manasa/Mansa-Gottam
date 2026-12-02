CLASS zcl_06_24_methoden_implement DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_24_METHODEN_IMPLEMENT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  connection to Lokal_GLOB_KLASSE
DATA connection TYPE REF TO lcl_localconnection.
DATA connections TYPE TABLE OF REF TO lcl_localconnection." local internal table one reference hold more objects
*DATA connection2 TYPE REF TO lcl_localconnection.

connection = NEW #( ).
connection->carrier_id = 'LH'.
connection->connection_id = 0400.

APPEND connection TO connections. "


connection = NEW #( ).
connection->carrier_id = 'AA'.
connection->connection_id = 0200.

APPEND connection TO connections.

connection = NEW #( ).  " CREATE OBJECT connection - we can also declare
connection->carrier_id = 'SQ'.
connection->connection_id = 0001.

APPEND connection TO connections.


*connection2 = connection. "value assignment of  or copy another referrenz variable

lcl_localconnection=>counter = 1313.    " static componenet directly with class name

LOOP AT connections INTO connection.
out->write( connection ).
ENDLOOP.

ENDMETHOD.
ENDCLASS.
