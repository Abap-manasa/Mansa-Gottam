CLASS zcl_06_db_25_modify_komly_itab DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_25_MODIFY_KOMLY_ITAB IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_connection,                "Lokale Definition einen Deklarierten Struktur
         carrier_id TYPE /dmo/carrier_id,
         connection_id TYPE /dmo/connection_id,
         airport_from_id TYPE /dmo/airport_from_id,
          airport_to_id TYPE /dmo/airport_to_id,
          carrier_name TYPE /dmo/carrier_name,
          END OF st_connection.


   TYPES tt_connection TYPE SORTED TABLE OF st_connection
                       WITH UNIQUE KEY carrier_id connection_id . "with UNIQUE KEY for Unique values

*   TYPES tt_connection TYPE SORTED TABLE OF st_connection
*                       WITH NON-UNIQUE KEY carrier_id connection_id . "with NON-UNIQUE KEY for NON Unique values

*TYPES tt_connection TYPE SORTED TABLE OF st_connection
*                       WITH NIQUE KEY carrier_id connection_id airport_from_id. " then these 3 values should be unique bcoz unique values can not change

 DATA connections TYPE tt_connection.    "Interne Tabelle auf lokal erstellter Tabelle.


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



INSERT connection INTO TABLE connections.

connection-carrier_id = 'QF'.
connection-connection_id = 017.   " using with connection is Workarea
connection-airport_from_id = 'JFK'.
connection-airport_to_id = 'PSG'.
connection-carrier_name = 'AirIndia'.



INSERT connection INTO TABLE connections.

*will not work with Unique Key duplicate values not allowed  you have to Modify values (JFK;PSG - 2 times) - Modify only non key attributes

connection-carrier_id = 'AF'.
connection-connection_id = 018.   "
connection-airport_from_id = 'JFK'.
connection-airport_to_id = 'PSG'.
connection-carrier_name = 'British airways'.


INSERT connection INTO TABLE connections.

* Modify TABLE Anweisung

connection = connections[ carrier_id = 'AF' ].

connection-airport_from_id = 'JKK'.
connection-airport_to_id = 'PSS'.

MODIFY TABLE connections FROM connection.

*2- Modify Aneisung ohne TABLE Anweisung

connection-airport_from_id = 'JKK'.
connection-airport_to_id = 'PSS'.

MODIFY connections FROM connection INDEX 2. " 2-Index 'AF with  values overwrite

*connection = connections[ airport_from_id = 'JFK' airport_to_id = 'PSG' ] . " key access ,WHEN 2 rows are there always prefer 1st row comparedto nextrow



*LOOP At connections into connection where airport_from_id = 'JFK' and airport_to_id = 'PSG'.

* 3- Modify ohne INDEX - changes to all values

*LOOP At connections into connection where airport_from_id and airport_to_id is not initial.
*connection-airport_from_id = 'JKK'.
*connection-airport_to_id = 'PSS'.
*ENDLOOP.

out->write( connections ).
*ENDLOOP.

  ENDMETHOD.
ENDCLASS.
