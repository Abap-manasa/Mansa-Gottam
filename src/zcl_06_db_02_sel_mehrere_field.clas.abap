CLASS zcl_06_db_02_sel_mehrere_field DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_02_SEL_MEHRERE_FIELD IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


  DATA airport_from_id TYPE /dmo/airport_from_id.
 DATA airport_to_id TYPE /dmo/airport_to_id.

  SELECT SINGLE
  FROM /dmo/connection
  FIELDS airport_from_id, airport_to_id
  WHERE carrier_id = 'LH'
  AND connection_id = '0500'
  INTO ( @airport_from_id, @airport_to_id ).

  IF sy-subrc <> 0. "sy-subrc=0 successful execution, <> 0 no data

out->write( 'Diesen Datensatz gibt es nicht'  ).


ELSE.
  out->write( airport_from_id && | | && airport_to_id  ).
ENDIF.
  ENDMETHOD.
ENDCLASS.
