CLASS zcl_06_db_07_lokal_struktur DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_07_LOKAL_STRUKTUR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

TYPES:BEGIN OF st_connection,  "Lokale structur deklariert
      airport_from_id TYPE /dmo/airport_from_id,
      airport_to_id TYPE /dmo/airport_to_id,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_connection.

*DATA connection_full TYPE /dmo/i_connection. " struktur auf eine CDS View

DATA connection TYPE st_connection. " LOKAL struktur auf lokal definiert


  SELECT SINGLE
  FROM /dmo/i_connection
  FIELDS DepartureAirport,DestinationAirport, \_Airline-Name

  WHERE AirlineID = 'LH'
  AND ConnectionID = '0400'
  INTO @connection.

  out->write( '....................................').
  out->write( 'Beispiel: LokalerStrukturtyp').
  out->write( connection ).


  IF sy-subrc <> 0. "sy-subrc=0 successful execution, <> 0 no data

out->write( 'Diesen Datensatz gibt es nicht'  ).


*ELSE.
*  out->write( connection  ).
ENDIF.
  ENDMETHOD.
ENDCLASS.
