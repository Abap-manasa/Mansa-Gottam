CLASS zcl_06_branch DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_BRANCH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA: number1 TYPE i,
        number2 TYPE i,
        op TYPE c LENGTH 1.
  DATA result TYPE p LENGTH 3 DECIMALS 2.

  DATA output TYPE string.

    number1 = 10.
    number2 = 20.
   op = '/'.


    CASE op.
     when '+'.
     result = number1 + number2.
     when '-'.
     result = number1 - number2.
      when '*'.
     result = number1 * number2.
      when '/'.
     TRY.
      result = number1 / number2.

      CATCH cx_sy_zerodivide.

      output = |Division durch Null ist nicht erlaubt!|.
      ENDTRY.

      when OTHERS.
     output = |' { op }'Kein GültigerOperator! |.

     ENDCASE.

     IF output IS INITIAL.  "bisher kein fehler

output = |Result is : { number1 } { op } { number2 } = { result }|.

ENDIF.

out->write( output ).
  ENDMETHOD.
ENDCLASS.
