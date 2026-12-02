CLASS zcl_06_db_22_kompitab_dele_val DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_22_KOMPITAB_DELE_VAL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_connection,                "Lokale Definition einen Deklarierten Struktur
         carrier_id TYPE /dmo/carrier_id,
         connection_id TYPE /dmo/connection_id,
         airport_from_id TYPE /dmo/airport_from_id,
          airport_to_id TYPE /dmo/airport_to_id,
          carrier_name TYPE /dmo/carrier_name,
          END OF st_connection.

* Append funktioniert nur mitStandard Tabellen

   TYPES tt_connection TYPE SORTED TABLE OF st_connection    "Lokaler Tabellentyp mit dem zeilentyp der lokalen Srktur
                       WITH NON-UNIQUE KEY carrier_id connection_id.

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
connection-airport_from_id = 'JFK'.
connection-airport_to_id = 'PSG'.
connection-carrier_name = 'AirIndia'.

Insert connection into TABLE connections.  "sorted table if records are not in sorted order ex. LH,AA then use insert statement for SORTED TABLE

DELETE connections where carrier_id = 'AA'.

CLEAR connections.  "Alles Löschen

IF connections IS INITIAL.
out->write( 'Tabelleist leer' ).
ENDIF.

*oder mit value Ausdruck einzelnen value

*connection = VALUE #( carrier_id = 'AA'
*                        connection_id = 017
*                       airport_from_id = 'JFK'
*                       airport_to_id = 'PSG'
*                       carrier_name = 'AirIndia' ).

* mit zusätzliche mehrerevalues
*connections = VALUE #( ( carrier_id = 'AA' connection_id = 0017 airport_from_id = 'FRA' airport_to_id = 'JFK' carrier_name = 'American Airline' )
*                       ( carrier_id = 'LH' connection_id = 0400 airport_from_id = 'BER' airport_to_id = 'SIN' carrier_name = 'Lufthansa' )
*                       ( carrier_id = 'JL' connection_id = 0815 airport_from_id = 'JFK' airport_to_id = 'FRA' carrier_name = 'Stefan Fly' ) ).


* oder mit Append direkt value add / dann brauchen wir keinen work area Connection not required

*APPEND VALUE #( carrier_id = 'AA'
*                       connection_id = 017
*                       airport_from_id = 'JFK'
*                       airport_to_id = 'PSG'
*                      carrier_name = 'AirIndia' )
*                      TO connections.

*APPEND connection TO connections.

"SORTED TABLE not work with append only with Insert, Append only work only for sorted order details. EX:LH

**INSERT connection into table connections.

* OR

*INSERT VALUE #( carrier_id = 'AA'
*                       connection_id = 017
*                       airport_from_id = 'JFK'
*                       airport_to_id = 'PSG'
*                      carrier_name = 'AirIndia' )
*                      INTO TABLE connections.

out->write( connections ).

  ENDMETHOD.
ENDCLASS.
