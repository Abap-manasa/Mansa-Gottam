CLASS zcl_06_methods DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_METHODS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  connection to Lokal_GLOB_KLASSE

* DATA carrier_id TYPE /dmo/carrier_id.
* DATA connection_id TYPE /dmo/connection_id.

DATA connection TYPE REF TO lcl_localconnection.
DATA connections TYPE TABLE OF REF TO lcl_localconnection." local internal table one reference hold more objects


connection = NEW #( ).

TRY.
    connection->set_attributes(
    EXPORTING
    i_carrier_id = 'AA'
    i_connection_id = 0017
    ).
  CATCH cx_abap_invalid_value.
    "handle exception
ENDTRY.


APPEND connection TO connections. "

connection = NEW #( ).
TRY.
    connection->set_attributes(
    i_carrier_id = 'LH'
    i_connection_id = 0400
    ).
  CATCH cx_abap_invalid_value.
    "handle exception
ENDTRY.

APPEND connection TO connections.

connection = NEW #( ).  " CREATE OBJECT connection - we can also declare
TRY.
    connection->set_attributes(
    i_carrier_id = 'SQ'
    i_connection_id = 0200
    ).
  CATCH cx_abap_invalid_value.
    "handle exception
ENDTRY.

APPEND connection TO connections.


*connection2 = connection. "value assignment of  or copy another referrenz variable

*lcl_localconnection=>counter = 1313. " static componenet directly with class name


LOOP AT connections INTO connection.
out->write( connection->get_output( ) ). " functional Method call and return parameter
ENDLOOP.


ENDMETHOD.
ENDCLASS.
