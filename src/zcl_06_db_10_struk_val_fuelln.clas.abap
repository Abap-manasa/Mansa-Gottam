CLASS zcl_06_db_10_struk_val_fuelln DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_10_STRUK_VAL_FUELLN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



TYPES:BEGIN OF st_connection,  "Geshatelter structur deklariert
      airport_from_id TYPE /dmo/airport_from_id,
      airport_to_id TYPE /dmo/airport_to_id,
      message TYPE symsg,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_connection.



DATA connection TYPE st_connection. " LOKAL struktur auf lokal definiert

connection = VALUE #( airport_from_id = 'FRA'
                       airport_to_id = 'JFK'
                       carrier_name = 'Airindia' ).

*       zweite value überschreibt den ersten

connection = VALUE #( airport_from_id = 'HAJ'
                       airport_to_id = 'BKK'
                       carrier_name = 'British Airways' ).

* Nicht angegebene Typen werden mit Initial Werten gefüllt
        out->write( '-----------------------------------------------------' ).
        out->write( 'Beispiel : Lokale Struktur mit Value füllen' ).
        out->write(  connection ).





  ENDMETHOD.
ENDCLASS.
