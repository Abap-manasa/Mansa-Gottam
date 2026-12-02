CLASS zcl_06_eml1_entitate_man_langu DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_EML1_ENTITATE_MAN_LANGU IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  Entity Manipulation Language(EML)- Read entities

DATA update_tab TYPE TABLE FOR UPDATE /dmo/i_agencyTP.

DATA input_keys TYPE TABLE FOR READ IMPORT /dmo/i_agencyTP.  " Tabel for the lese import

DATA result_tab TYPE TABLE FOR READ RESULT /dmo/i_agencyTP.  "Table for the read result

input_keys = VALUE #( ( agencyID = '070050' ) ). "Bis hierin input_keys nur die agencyID

* Read enties

READ ENTITIES OF /DMO/I_AGENCYTP   " Name der verhaltens definition
             ENTITY /DMO/AGENCY            "Alias Name der in derdefinierten Entität
             ALL FIELDS              " oder agencyID, NAme, street ,postal code- Feld auswahl
             WITH  input_keys        "Table mit Abfrage parameters(in control structure)
             RESULT result_tab .     "ab hierdasresult in the Result result_tab

*  Update Entities

 MODIFY ENTITIES OF /DMO/I_AGENCYTP
             ENTITY /DMO/AGENCY
             UPDATE
             FIELDS ( name )    " to change field
             with update_tab.   "table mit den zu verbuchenden Daten.

*COMMIT ENTITIES.     "with commit only update will be persistent

             out->write( result_tab ).

  ENDMETHOD.
ENDCLASS.
