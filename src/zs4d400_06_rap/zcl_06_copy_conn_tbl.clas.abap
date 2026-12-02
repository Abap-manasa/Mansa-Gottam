CLASS zcl_06_copy_conn_tbl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_COPY_CONN_TBL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    "1. Read data from the source table
  SELECT FROM /dmo/connection
    FIELDS *
    INTO TABLE @DATA(lt_connection).

  "2. Create target internal table
  DATA lt_target TYPE TABLE OF z06aconn.

  "3. Copy records and generate UUIDs
  LOOP AT lt_connection INTO DATA(ls_connection).

    DATA(ls_target) = VALUE z06aconn( ).

    MOVE-CORRESPONDING ls_connection TO ls_target.

    ls_target-uuid = cl_system_uuid=>create_uuid_x16_static( ).

    APPEND ls_target TO lt_target.

  ENDLOOP.

  "4. Insert records into database
  INSERT z06aconn FROM TABLE @lt_target.

  "5. Display result
  IF sy-subrc = 0.

    out->write( |Successfully inserted { sy-dbcnt } records.| ).

  ELSE.

    out->write( 'Insert was not successful.' ).

  ENDIF.

ENDMETHOD.
ENDCLASS.
