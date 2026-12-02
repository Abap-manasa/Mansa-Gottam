CLASS zcl_06_db_24_komp_correspo_val DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_24_KOMP_CORRESPO_VAL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_connection,                "Lokale Definition einen Deklarierten Struktur
         carrier_id TYPE /dmo/carrier_id,
         connection_id TYPE /dmo/connection_id,
         airport_from_id TYPE /dmo/airport_from_id,
          airport_to_id TYPE /dmo/airport_to_id,
          name TYPE /dmo/carrier_name,
          END OF st_connection.


   TYPES tt_connection TYPE STANDARD TABLE OF st_connection    "Lokaler Tabellentyp mit dem zeilentyp der lokalen Srktur
                       WITH NON-UNIQUE KEY carrier_id connection_id.



 DATA carriers TYPE tt_connection.    "Interne Tabelle auf lokal erstellter Tabelle.

DATA carrier TYPE TABLE OF /dmo/carrier.

carriers = VALUE #( ( carrier_id = 'AA'  name = 'American Airline' )
                    ( carrier_id = 'LH'  name = 'Lufthansa' )
                    ( carrier_id = 'JL'  name = 'Stefan Fly' ) ).

*                    connection = connections. "execute with fehler diff columns

                    carrier = CORRESPONDING #( carriers ).
out->write( carrier ).

  ENDMETHOD.
ENDCLASS.
