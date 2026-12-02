CLASS zcl_06_13_if_case DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_13_IF_CASE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
DATA: number1 TYPE i,
         number2 Type i,
         result TYPE i.

   number1 = 14.
   number2 = 17.

* IF Anweisung

  IF number1 > number2.
     out->write( |Zahl1 ist größer| ).
  ELSEIF number1 < number2.
     out->write( |Zahl2 ist größer| ).
  ELSE.
     out->write( |Beide Zahlen sind gleich| ).
  ENDIF.

  result = number1 + number2.

* Case Anweisung

  CASE result.
  WHEN 12.
  out->write( |Boh richtige 12 erwischt| ).
  WHEN 22.
  out->write( |Boh richtige 22 erwischt| ).
  WHEN 31.
  out->write( |Boh richtige 31 erwischt| ).
  WHEN OTHERS.
  out->write( |Das war leider nichts| ).

  ENDCASE.



  ENDMETHOD.
ENDCLASS.
