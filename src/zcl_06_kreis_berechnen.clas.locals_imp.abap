*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_kreisberechnung definition.
  public section.

  CONSTANTS pi TYPE f VALUE  '3.141592653589793233'.
*   functional methods return values - only 1 return value

CLASS-METHODS:umfang IMPORTING radius TYPE f RETURNING VALUE(u) TYPE f.

CLASS-METHODS:flaeche IMPORTING radius TYPE f RETURNING VALUE(fl) TYPE f.

CLASS-METHODS:durchmesser IMPORTING radius TYPE f RETURNING VALUE(d) TYPE f.

  protected section.
  private section.

endclass.

class lcl_kreisberechnung implementation.

  method umfang.

u = 2 * pi * radius.
  endmethod.

  method flaeche.
  fl = pi * radius ** 2.

  endmethod.

  method durchmesser.

d = 2 * radius .

  endmethod.

endclass.
