CLASS zcl_06_07_variable_clear DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_07_VARIABLE_CLEAR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA: my_var1 TYPE i,
        my_var2 TYPE i VALUE 1234,
        my_var3 TYPE string,
        my_var4 TYPE n LENGTH 4 VALUE '1234'.


   my_var1 = my_var3.
   my_var3 = 'Hello World'.


   out->write( my_var1 && | | && my_var2 && | | && my_var3 && | | && my_var4 ).


  CLEAR: my_var1,    " Wert wird auf Null zurückgesetzt
         my_var2,    " Wert wird  null zurückgesetzt
         my_var3,    " wird auf leer zurückgesetzt
         my_var4.


   out->write( my_var1 && | | && my_var2 && | | && my_var3 && | | && my_var4  ).

  ENDMETHOD.
ENDCLASS.
