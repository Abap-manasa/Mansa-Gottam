CLASS zcl_06_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_TEST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


TYPES: BEGIN OF st_connection,  " either use local structure  or global tableor structure
       airport_from_id TYPE /dmo/airport_from_id,
       airport_to_id TYPE /dmo/airport_to_id,
       carrier_id  TYPE /dmo/carrier_name,
        END OF st_connection.

TYPES tt_connection TYPE TABLE OF st_connection.
*DATA connection TYPE /dmo/connection.

*DATA connection TYPE st_connection.
DATA connections TYPE tt_connection.
DATA connection like LINE OF connections.

connection-airport_from_id = 'SIN'.
connection-airport_to_id = 'JFK'.
connection-carrier_id = 'LH'.

Append connection TO connections.

connection-airport_from_id = 'BKK'.
connection-airport_to_id = 'HAJ'.
connection-carrier_id = 'AA'.

Append connection TO connections.






  ENDMETHOD.
ENDCLASS.
