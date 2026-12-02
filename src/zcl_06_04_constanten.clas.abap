CLASS zcl_06_04_constanten DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_04_CONSTANTEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  constants we have to declare value mandatory

 CONSTANTS my_const1 TYPE i VALUE 35000.
 CONSTANTS my_const2 TYPE string value ' Hallo MANASA' .
 CONSTANTS my_const TYPE n VALUE IS INITIAL.



out->write( my_const1 && | | && my_const2 && | | && my_const ).



  ENDMETHOD.
ENDCLASS.
