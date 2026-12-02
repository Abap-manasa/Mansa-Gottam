CLASS zcl_06_db_14_into_correspond DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_14_INTO_CORRESPOND IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



TYPES:BEGIN OF st_connection,
      airport_from_id TYPE /dmo/airport_from_id,
      airport_to_id TYPE /dmo/airport_to_id,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_connection.


DATA connection TYPE st_connection.

*DATA connections TYPE /dmo/connection.

select SINGLE
FROm /dmo/connection  "fetching data from CDS view
FIELDS *
WHERE carrier_id = 'LH'
INTO CORRESPONDING FIELDS OF @connection.

out->write( connection ).



  ENDMETHOD.
ENDCLASS.
