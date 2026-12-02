CLASS zcl_06_db_04_selec_array_fetch DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_DB_04_SELEC_ARRAY_FETCH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


  DATA connect TYPE /dmo/connection.
 DATA t_conn TYPE TABLE OF /dmo/connection.


SELECT * FROM /dmo/connection
Where carrier_id = 'LH'
INTO TABLE @t_conn.


 IF sy-subrc <> 0.
 out->write( 'Diesen Datensatz gibt es nicht' ).
 ELSE.

ENDIF.

LOOP AT t_conn INTO connect.
out->write( connect ).


ENDLOOP.
out->write( sy-dbcnt ). " counterin loops or tables

  ENDMETHOD.
ENDCLASS.
