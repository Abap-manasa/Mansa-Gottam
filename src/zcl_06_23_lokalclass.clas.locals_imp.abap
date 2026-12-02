*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
*class lcl_localcassconnection_ definition create private.
Class lcl_localconnection definition create public. "or we can remove create part also .
*Class lcl_localcassconnection_ definition
  public section.
DATA carrier_id TYPE /dmo/carrier_id.
DATA connection_id TYPE /dmo/connection_id.

CLASS-DATA counter TYPE i. " static attributes

  protected section.
  private section.

endclass.

class lcl_localconnection implementation.

endclass.
