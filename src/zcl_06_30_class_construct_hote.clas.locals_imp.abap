*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
*class lcl_localcassconnection_ definition create private.
class lcl_hotel definition. " create public.

  PUBLIC SECTION.



    METHODS constructor
      IMPORTING
        i_name TYPE string
        i_rooms TYPE i
        i_beds TYPE i
        i_pools TYPE i
        RAISING
        cx_abap_invalid_value.


    METHODS get_attributes
      EXPORTING
        e_name  TYPE string
        e_rooms TYPE i
        e_beds  TYPE i
        e_pools TYPE i.

     CLASS-METHODS class_constructor.

     CLASS-METHODS get_n_o_hotel RETURNING VALUE(r_count) TYPE string_table.


  PROTECTED SECTION.


  PRIVATE SECTION.

    DATA name TYPE string.
    DATA rooms TYPE i.
    DATA beds TYPE i.
    DATA pools TYPE i.

    CLASS-DATA n_o_hotels TYPE i.

    CLASS-DATA table TYPE TABLE OF string.




ENDCLASS.

CLASS lcl_hotel IMPLEMENTATION.

  METHOD class_constructor.

  DATA text TYPE string VALUE 'Classconstrucktor ausgelöst'.
  append text to table.

  ENDMETHOD.

  METHOD constructor.

  IF i_name is initial or i_rooms is INITIAL.
           RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.

    me->name = i_name.
    me->rooms = i_rooms.
    me->beds = i_beds.
    me->pools = i_pools.

    n_o_hotels = n_o_hotels + 1.

  ENDMETHOD.

*  METHOD set_attributes.
*
*    IF i_name is initial or i_rooms is INITIAL.
*           RAISE EXCEPTION TYPE cx_abap_invalid_value.
*    ENDIF.
*
*    me->name = i_name.
*    me->rooms = i_rooms.
*    me->beds = i_beds.
*    me->pools = i_pools.
*    n_o_hotels = n_o_hotels + 1.
*
*  ENDMETHOD.

  METHOD get_attributes.

    e_name = name.
    e_rooms = rooms.
    e_beds = beds.
    e_pools = pools.

  ENDMETHOD.

  METHOD get_n_o_hotel.

   APPEND |-----------------------------------------------------| to r_count.
   APPEND | Gesamtanzahl der Hotels: { n_o_hotels }             | to r_count.

  ENDMETHOD.

endclass.
