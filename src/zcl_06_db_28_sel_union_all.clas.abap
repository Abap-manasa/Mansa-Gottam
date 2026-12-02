CLASS zcl_06_db_28_sel_union_all DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_28_SEL_UNION_ALL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



  SELECT
  FROM /dmo/i_carrier
  FIELDS 'Airline' as TYPE, AirlineID as ID, Name
  WHERE CurrencyCode = 'GBP'

UNION

  SELECT FROM /dmo/i_airport
  FIELDS 'Airport' AS TYPE, AirportID as ID, Name
  where City = 'London'

  INTO TABLE @DATA(Namen)." inline only with standardtable not with other tables





  out->write( Namen ).

  ENDMETHOD.
ENDCLASS.
