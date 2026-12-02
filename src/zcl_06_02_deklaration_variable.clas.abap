CLASS zcl_06_02_deklaration_variable DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_02_DEKLARATION_VARIABLE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

TYPES c_type TYPE c LENGTH 11.

    DATA nachname TYPE c_type.

    nachname = 'Breidenbach'.

    DATA my_var1 TYPE i.
    DATA my_var2 TYPE string.
    DATA my_var3 TYPE string value `Hallo Welt`.

    out->write( my_var3 && | | && 'Hallo' && | | && nachname ) .
    "Zwischen den PIPES bestimmt Leerzeichen

  ENDMETHOD.
ENDCLASS.
