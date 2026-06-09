CLASS zat_class_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  data:lv_out1 TYPE string,
       lv_out type string.

    INTERFACES: if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZAT_CLASS_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

      lv_out1 = 'This is a test of lv_out1 in '.
      lv_out = 'This is second line for lv_out'.
   out->get(
     EXPORTING
       data   = ' get method'
       name   = lv_out1
     RECEIVING
       output = lv_out
   ).

    out->write(
      EXPORTING
        data   = 'Welcome to the First Class.'
      name   = lv_out1
*       RECEIVING
*         output = lv_out2


    ).
  ENDMETHOD.
ENDCLASS.
