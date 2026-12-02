CLASS zcl_06_db_18_geschachtelt_join DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_18_GESCHACHTELT_JOIN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


* Nested join
DATA connection TYPE /dmo/connection.

SELECT SINGLE
FROM ( /dmo/connection as c

LEFT OUTER JOIN /dmo/airport as a
ON c~airport_from_id = a~airport_id ) "Erster Join mitALias a für Flughafen

LEFT OUTER JOIN /dmo/airport as t "zweite
ON c~airport_to_id = t~airport_id

FIELDS c~carrier_id,c~connection_id,
       c~airport_from_id, c~airport_to_id,

       a~name as AIRPORT_FROM_NAME,
       t~name as AIRPORT_TO_NAME

where carrier_id = 'LH'
INTO @DATA(connection_join).
out->write( connection_join ).

  ENDMETHOD.
ENDCLASS.
