CLASS zcl_06_eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_EML IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  Entity Manipulation Language(EML)- Read entities

DATA agencies_upd TYPE TABLE FOR UPDATE /dmo/i_agencyTP.

agencies_upd = VALUE #( ( agencyID = '070050' name = 'Bolero' ) ).

*  Update Entities

 MODIFY ENTITIES OF /DMO/I_AGENCYTP
             ENTITY /DMO/AGENCY
             UPDATE
             FIELDS ( name )    " to change field
             with agencies_upd.   "table mit den zu verbuchenden Daten.

COMMIT ENTITIES.     "with commit only update will be persistent,

             out->write( agencies_upd ).

  ENDMETHOD.
ENDCLASS.
