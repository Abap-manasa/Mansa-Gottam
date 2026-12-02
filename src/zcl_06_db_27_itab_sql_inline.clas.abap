CLASS zcl_06_db_27_itab_sql_inline DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_27_ITAB_SQL_INLINE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


TYPES : BEGIN OF st_carrier,
        AirportID TYPE /dmo/airport_id,
        Name TYPE /dmo/carrier-name,
        END of st_carrier.

*   Inline declaration


  SELECT
  FROM /dmo/i_airport
  FIELDS AirportID, Name AS AirportName " Alias name
  WHERE city = 'London'
  INTO TABLE @DATA(airport_full)." inline only with standardtable not with other tables

*  mit single kein Table zusammen



  out->write( airport_full ).

  ENDMETHOD.
ENDCLASS.
