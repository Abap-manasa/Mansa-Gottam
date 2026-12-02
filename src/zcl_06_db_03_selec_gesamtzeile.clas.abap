CLASS zcl_06_db_03_selec_gesamtzeile DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_03_SELEC_GESAMTZEILE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


  DATA connect TYPE /dmo/connection.

*  SELECT SINGLE *
*  FROM /dmo/connection
**  FIELDS airport_from_id
*  WHERE carrier_id = 'LH'
*  AND connection_id = '0400'
*  INTO @connect.

SELECT * FROM /dmo/connection
Where carrier_id = 'LH'  "when keine WHERE KLAUSE GESAMTE Tabelle
AND connection_id = '0400'
INTO @connect.

out->write( connect ). "muss in derschleife stehen vordem ENDSELECR

ENDSELECT. "Schleife mit ENDSELECT

 IF sy-subrc <> 0.
 out->write( 'Diesen Datensatz gibt es nicht' ).
 ELSE.

ENDIF.

  ENDMETHOD.
ENDCLASS.
