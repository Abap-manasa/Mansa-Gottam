*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
*class lcl_localcassconnection_ definition create private.
Class lcl_localconnection definition. "or we can remove create part also .

  public section.



CLASS-DATA counter TYPE i READ-ONLY.

*METHODS set_attributes
*IMPORTING
*i_carrier_id TYPE /dmo/carrier_id Optional
*i_connection_id TYPE /dmo/connection_id


METHODS constructor
  IMPORTING
    i_carrier_id TYPE /dmo/carrier_id
    i_connection_id TYPE /dmo/connection_id
    RAISING
  cx_abap_invalid_value.
    METHODS get_output RETURNING VALUE(r_output) TYPE string_table.

  protected section.
  private section.

    DATA carrier_id TYPE /dmo/carrier_id.
    DATA connection_id TYPE /dmo/connection_id.


endclass.

class lcl_localconnection implementation.

  method constructor.
  IF i_carrier_id IS INITIAL OR i_connection_id IS INITIAL.
      RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.
    me->carrier_id = i_carrier_id.
    me->connection_id = i_connection_id.
   counter = counter + 1.
  endmethod.



*  method set_attributes.
*
*  If i_carrier_id IS INITIAL OR i_connection_id IS INITIAL.
*  RAISE EXCEPTION TYPE cx_abap_invalid_value.
* ENDIF.
*
*  carrier_id = i_carrier_id. " oder me->carrier_id = i_carrier_id.
*connection_id = i_connection_id.
*counter = counter + 1.
*endmethod.



  method get_output.
  APPEND |..................................| TO r_output.
  APPEND |Carrier:   { carrier_id }| TO r_output.
  APPEND |Connection  { connection_id }| TO r_output.

  endmethod.

endclass.
