*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
*class lcl_localcassconnection_ definition create private.
Class lcl_localconnection definition . "or we can remove create part also .

  public section.
DATA carrier_id TYPE /dmo/carrier_id.   " Hier ist der Zugriff noch möglich
DATA connection_id TYPE /dmo/connection_id.

    CLASS-DATA conn_counter TYPE i.

    METHODS set_attributes
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
      RAISING
        cx_abap_invalid_value.

    METHODS get_output RETURNING VALUE(r_output) TYPE string_table.

*    METHODS get_attributes
*      EXPORTING
*        e_carrier_id    TYPE /dmo/carrier_id
*        e_connection_id TYPE /dmo/connection_id.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_localconnection IMPLEMENTATION.

  METHOD set_attributes.

    IF i_carrier_id IS INITIAL OR i_connection_id IS INITIAL.
      RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.

    carrier_id = i_carrier_id.
    connection_id = i_connection_id.

  ENDMETHOD.

*  METHOD get_attributes.
*
*    e_carrier_id = carrier_id.
*    e_connection_id = connection_id.
*
*  ENDMETHOD.

  METHOD get_output.

    APPEND |---------------------------------------| TO r_output.
    APPEND | Carrier:    { carrier_id }            | TO r_output.
    APPEND | Connection: { connection_id }         | TO r_output.

  ENDMETHOD.

endclass.
