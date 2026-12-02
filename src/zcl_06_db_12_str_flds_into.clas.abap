CLASS zcl_06_db_12_str_flds_into DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_12_STR_FLDS_INTO IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



TYPES:BEGIN OF st_connection,  "Geshatelter structur deklariert
      airport_from_id TYPE /dmo/airport_from_id,
      airport_to_id TYPE /dmo/airport_to_id,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_connection.


DATA connection TYPE st_connection. " LOKAL struktur auf lokal definiert

select SINGLE
FROm /dmo/i_connection  "fetching data from CDS view
FIELDS DepartureAirport, DestinationAirport,\_Airline-Name
WHERE AirlineID = 'LH'
INTO @connection.


        out->write(  connection ).

  ENDMETHOD.
ENDCLASS.
