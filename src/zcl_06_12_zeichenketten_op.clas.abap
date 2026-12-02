CLASS zcl_06_12_zeichenketten_op DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_12_ZEICHENKETTEN_OP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA: result TYPE string,
      teil1 TYPE string VALUE 'Hallo',
      teil2 TYPE string VALUE 'welt'.

 out->write( teil1 && teil2 ).    " Hier ohne Leerzeichen

        out->write( teil1 && | | && teil2 ).    " Hier mit Leerzeichen





  ENDMETHOD.
ENDCLASS.
