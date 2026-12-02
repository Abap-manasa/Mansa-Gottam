CLASS zcl_06_db_17_join_syntax DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_17_JOIN_SYNTAX IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA connection TYPE /dmo/connection.

SELECT SINGLE
FROM /dmo/connection as c
LEFT OUTER JOIN /dmo/airport as a
ON c~airport_from_id = a~airport_id
FIELDS c~carrier_id,c~connection_id,
       c~airport_from_id, c~airport_to_id,
       a~name

where carrier_id = 'LH'
INTO @DATA(connection_join).
out->write( connection_join ).

  ENDMETHOD.
ENDCLASS.
