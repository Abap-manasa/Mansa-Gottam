CLASS zcl_06_01_abap_syntax DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_01_ABAP_SYNTAX IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   Beispiel für eine ABAP Anweisung

    DATA name TYPE c LENGTH 10 VALUE ' MAX'.
    DATA text TYPE string.

    CONCATENATE 'Hallo Stefan' name INTO Text.

    out->write( text ).

* Beispiel für Ausdrücke

    text = 'Hello'.
    text = name.

    text = replace( val = 'Hello World'
                    sub = 'Welt'                " mit World würde der Wert weggenommen werden
                    with = name ).

    out->write( text ).                    " also mit Welt Ausgabe = Hello / mit Welt Hello World

    text = COND #(  WHEN text = 'Hello World' THEN 'Hallo Rita' && Name ELSE text ).
    " Hello World wird durch Hallo Rita ersetzt.

    out->write( text ).


  ENDMETHOD.
ENDCLASS.
