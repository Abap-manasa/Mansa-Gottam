CLASS zcl_06_practice_1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_PRACTICE_1 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(lv_total) = 1500.

  DATA(lv_result) = COND string(

    WHEN lv_total > 1000 THEN 'High'
    WHEN lv_total > 500 THEN 'Medium'
    ELSE 'Low'
    ).

    out->write( lv_result ).
  ENDMETHOD.
ENDCLASS.
