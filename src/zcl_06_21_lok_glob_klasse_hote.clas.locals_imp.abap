*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
*class lcl_localcassconnection_ definition create private.
class lcl_hotel definition. " create public.

  public section.

  DATA name TYPE string.
  DATA rooms TYPE i.
  DATA beds TYPE i.
  DATA pools TYPE i.

  CLASS-DATA counter TYPE i. "static attribute


  protected section.



  private section.



endclass.

class lcl_hotel implementation.

endclass.
