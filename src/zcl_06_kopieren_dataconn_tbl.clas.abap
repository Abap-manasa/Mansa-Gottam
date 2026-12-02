CLASS zcl_06_kopieren_dataconn_tbl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_KOPIEREN_DATACONN_TBL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  SELECT FROM /dmo/connection
  FIELDS *
  INTO TABLE @DATA(tl_target).

DATA tabl_target TYPE TABLE OF z06_connection.

tabl_target = CORRESPONDING #( tl_target ).

Insert z06_connection FROM TABLE @tabl_target .

  ENDMETHOD.
ENDCLASS.
