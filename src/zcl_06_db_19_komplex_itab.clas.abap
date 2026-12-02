CLASS zcl_06_db_19_komplex_itab DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_19_KOMPLEX_ITAB IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA connections_1 TYPE TABLE OF /dmo/connection."standard internal table normal syntax

  DATA connections_2 TYPE STANDARD TABLE OF /dmo/connection
                     with NON-UNIQUE DEFAULT KEY.              "standard Tabelle mit nicht eindeutigen Schlüssel

  DATA connections_3 TYPE SORTED TABLE OF /dmo/connection
                    with NON-UNIQUE KEY airport_from_id airport_to_id. " sortiert Tabelle mit einem nicht eindeutigem Schlüssel

  DATA connections_4 TYPE HASHED TABLE OF /dmo/connection
                      WITH UNIQUE  KEY carrier_id connection_id.     " Hash Tabelle mit eindeutigen Schlüssel

  DATA connections_5 TYPE /dmo/t_flight.  "Interne Tabelle auf einem Globalen Tabellen Typ.

  TYPES: BEGIN OF st_connection,                "Lokale Definition einen Deklarierten Struktur
         carrier_id TYPE /dmo/carrier_id,
         connection_id TYPE /dmo/connection_id,
         airport_from_id TYPE /dmo/airport_from_id,
          airport_to_id TYPE /dmo/airport_to_id,
          carrier_name TYPE /dmo/carrier_name,
          END OF st_connection.

    TYPES tt_connection TYPE SORTED TABLE OF st_connection    "Lokaler Tabellentyp mit dem zeilentyp der lokalen Srktur
                        WITH UNIQUE KEY carrier_id connection_id.

 DATA connections_6 TYPE tt_connection.    "Interne Tabelle auf lokal erstellter Tabelle.

out->write( connections_6 ).

  ENDMETHOD.
ENDCLASS.
