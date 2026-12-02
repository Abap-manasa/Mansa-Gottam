CLASS zcl_06_db_09_nest_struk_fuelln DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_09_NEST_STRUK_FUELLN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



TYPES:BEGIN OF st_connection,  "Geshatelter structur deklariert
      airport_from_id TYPE /dmo/airport_from_id,
      airport_to_id TYPE /dmo/airport_to_id,
      message TYPE symsg,
      carrier_name TYPE /dmo/carrier_name,
      END OF st_connection.



DATA connection TYPE st_connection. " LOKAL struktur auf lokal definiert



connection-airport_from_id = 'HAJ'. " Access strcuture componens using component selector(-)
connection-airport_to_id = 'BKK'.
connection-carrier_name = 'AirIndia'.

connection-message-msgty = 'E'.
connection-message-msgid = 'Manasa'.
connection-message-msgno = '08'.

  out->write( '....................................' ).
  out->write( 'Beispiel: LokalerStrukturtyp' ).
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
