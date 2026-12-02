CLASS zcl_06_db_23_komp_indx_key_val DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_23_KOMP_INDX_KEY_VAL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_connection,                "Lokale Definition einen Deklarierten Struktur
         carrier_id TYPE /dmo/carrier_id,
         connection_id TYPE /dmo/connection_id,
         airport_from_id TYPE /dmo/airport_from_id,
          airport_to_id TYPE /dmo/airport_to_id,
          carrier_name TYPE /dmo/carrier_name,
          END OF st_connection.

* Append funktioniert nur mitStandard Tabellen

   TYPES tt_connection TYPE STANDARD TABLE OF st_connection    "Lokaler Tabellentyp mit dem zeilentyp der lokalen Srktur
                       WITH NON-UNIQUE KEY carrier_id connection_id.

* TYPES tt_connection TYPE SORTED TABLE OF  st_connection
*                        WITH NON-UNIQUE KEY carrier_id connection_id.

 DATA connections TYPE tt_connection.    "Interne Tabelle auf lokal erstellter Tabelle.

* DATA connection TYPE st_connection.  "Arbeitsbereich Struktur auflokaler struktur , oder

 DATA connection LIKE LINE OF connections.  " Arbeitsbereich auf zeilentyp der Intern Tabelle

* Befüllen des Arbeitsbereichs entweder mit Struktur- : Struktur immer mit Kommonenten selektor

connection-carrier_id = 'LH'.
connection-connection_id = 0400.   " using with connection is Workarea
connection-airport_from_id = 'HAJ'.
connection-airport_to_id = 'BKK'.
connection-carrier_name = 'American Airways'.

APPEND connection TO connections.

connection-carrier_id = 'AA'.
connection-connection_id = 017.   " using with connection is Workarea
connection-airport_from_id = 'BKK'.
connection-airport_to_id = 'FRA'.
connection-carrier_name = 'AirIndia'.



APPEND connection TO connections.

connection-carrier_id = 'QF'.
connection-connection_id = 017.   " using with connection is Workarea
connection-airport_from_id = 'JFK'.
connection-airport_to_id = 'PSG'.
connection-carrier_name = 'AirIndia'.



APPEND connection TO connections.

connection-carrier_id = 'AF'.
connection-connection_id = 018.   " using with connection is Workarea
connection-airport_from_id = 'JFK'.
connection-airport_to_id = 'PSG'.
connection-carrier_name = 'British airways'.



APPEND connection TO connections.

*connection = connections[ 2 ].  " Indexzugriff 2 zeile

*connection = connections[ airport_from_id = 'JFK' airport_to_id = 'PSG' ] . " key access ,WHEN 2 rows are there always prefer 1st row comparedto nextrow

*sort connections ASCENDING by carrier_id.   " für sorted table

LOOP At connections into connection where airport_from_id = 'JFK' and airport_to_id = 'PSG'.

out->write( connections ).
ENDLOOP.

  ENDMETHOD.
ENDCLASS.
