CLASS zcl_06_db_06_strukt_variabeln DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_06_STRUKT_VARIABELN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA connection_full TYPE /dmo/i_connection. " struktur auf eine CDS View


  SELECT SINGLE
  FROM /dmo/i_connection
  FIELDS AirlineID,ConnectionID,DepartureAirport,DestinationAirport,DepartureTime
  WHERE AirlineID = 'LH'
  AND ConnectionID = '0400'
  INTO @connection_full.

  IF sy-subrc <> 0. "sy-subrc=0 successful execution, <> 0 no data

out->write( 'Diesen Datensatz gibt es nicht'  ).


ELSE.
  out->write( connection_full  ).
ENDIF.
  ENDMETHOD.
ENDCLASS.
