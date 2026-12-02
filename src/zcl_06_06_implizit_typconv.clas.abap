CLASS zcl_06_06_implizit_typconv DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_06_IMPLIZIT_TYPCONV IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
DATA: my_int TYPE i,
       my_result TYPE p LENGTH 8 DECIMALS 2,
       my_char10 TYPE c LENGTH 11 VALUE 'MANASA' ,
       my_char4 TYPE c LENGTH 4 VALUE 'HOME',
       my_string TYPE string.

*       Implizierte TYPkonvertierung
my_int = '1234'.   " c-> i
my_result = '-2345.15'.  " c->p potenzieller info
my_string = 'HAllo'.

out->write(  my_int ).

CLEAR: my_int, "wert wird auf Null zurückgesetzt
       my_result, "wert wird zurückgesetzt
       my_string . "wert wird auf leer zurückgesetzt






  ENDMETHOD.
ENDCLASS.
