CLASS zcl_06_db_13_alle_fld DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_13_ALLE_FLD IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


*DATA connection TYPE z06_i_connection.
select SINGLE
FROm z06_i_connection  "fetching data from CDS view
FIELDS *
WHERE AirlineID = 'LH'
INTO @DATA(connection).


        out->write( connection ).

  ENDMETHOD.
ENDCLASS.
