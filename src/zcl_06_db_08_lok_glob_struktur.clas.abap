CLASS zcl_06_db_08_lok_glob_struktur DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_08_LOK_GLOB_STRUKTUR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Beispiel 1: Struktur CDS VIEW als STrkturtyp

DATA connection_full TYPE /dmo/i_connection." Global strucktur

SELECT SINGLE
  FROM /dmo/i_connection
  FIELDS AirlineID,ConnectionID,DepartureAirport,DestinationAirport,DepartureTime
  WHERE AirlineID = 'LH'
  AND ConnectionID = '0400'
  INTO @connection_full.

   out->write( '....................................').
  out->write( 'Beispiel: CDS View als Strukturtyp').
  out->write( connection_full ).


*  Bespiel 1: Global Strukturtyp..............................................


  DATA message TYPE symsg.

 out->write( '....................................').
  out->write( 'Beispiel: CDS View als Strukturtyp').
  out->write( message ).

*Beispiel LokalerStrucktur

TYPES:BEGIN OF st_connection,  "Lokale structur deklariert
      airport_from_id TYPE /dmo/airport_from_id,
      airport_to_id TYPE /dmo/airport_to_id,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_connection.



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

*Be-4 Geshatelter Strukturtyp........................................

TYPES : BEGIN OF st_nested,
       airport_from_id TYPE /dmo/airport_from_id ,
      airport_to_id TYPE /dmo/airport_to_id ,
      message TYPE symsg,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_nested.

DATA connection_nested TYPE  st_nested.


        out->write( '-----------------------------------------------------' ).
        out->write( 'Beispiel 4: Geschachtelter Strukturtyp' ).
        out->write( connection_nested ).


  IF sy-subrc <> 0. "sy-subrc=0 successful execution, <> 0 no data

out->write( 'Diesen Datensatz gibt es nicht'  ).


ENDIF.
  ENDMETHOD.
ENDCLASS.
