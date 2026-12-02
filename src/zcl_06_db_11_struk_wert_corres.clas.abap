CLASS zcl_06_db_11_struk_wert_corres DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_11_STRUK_WERT_CORRES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



TYPES:BEGIN OF st_connection,  "Geshatelter structur deklariert
      airport_from_id TYPE /dmo/airport_from_id,
      airport_to_id TYPE /dmo/airport_to_id,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_connection.

TYPES: BEGIN OF st_connection_nested,                    " Lokale Strutur deklariert
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
              message TYPE symsg,
            carrier_name    TYPE /dmo/carrier_name,
           END OF st_connection_nested.



DATA connection TYPE st_connection. " LOKAL struktur auf lokal definiert
DATA connection_nested TYPE st_connection_nested.

connection = VALUE #( airport_from_id = 'FRA'
                       airport_to_id = 'JFK'
                       carrier_name = 'Airindia' ).

*       zweite value überschreibt den ersten

connection = VALUE #( airport_from_id = 'HAJ'
                       airport_to_id = 'BKK'
                       carrier_name = 'British Airways' ).

*connection_nested = connection.      " Hier wird das Ergebnis falsch angezeigt

connection_nested  = CORRESPONDING #( connection ).

* Nicht angegebene Typen werden mit Initial Werten gefüllt
        out->write( '-----------------------------------------------------' ).
        out->write( 'Beispiel : Lokale Struktur mit Value füllen' ).
        out->write(  connection_nested ).





  ENDMETHOD.
ENDCLASS.
