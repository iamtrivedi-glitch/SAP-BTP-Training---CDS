CLASS zat_amdp_in_amdp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    INTERFACES if_amdp_marker_hdb.
    TYPES: BEGIN OF ty_prod1,
             client  TYPE mandt,
             product TYPE   zat_de_02_id,
*          bp_role type zat_de_01,
           END OF TY_prod1,
           tt_prod1 TYPE TABLE OF ty_prod1.
    TYPES: BEGIN OF ty_prod,
             client  TYPE mandt,
             product TYPE   zat_de_02_id,
             bp_role TYPE zat_de_01,
           END OF TY_prod,
           tt_prod TYPE TABLE OF ty_prod,

           BEGIN OF ty_prod2,
             client   TYPE mandt,
             product  TYPE   zat_de_02_id,
             name     TYPE char100,
             category TYPE char80,
           END OF TY_prod2,
           tt_prod2 TYPE TABLE OF ty_prod2.
    CLASS-METHODS get_prod AMDP OPTIONS CDS SESSION CLIENT DEPENDENT
      EXPORTING VALUE(et_prod) TYPE tt_prod.
    CLASS-METHODS get_data AMDP OPTIONS CDS SESSION CLIENT DEPENDENT
      EXPORTING VALUE(et_prod2) TYPE tt_prod2
                VALUE(et_prod1) TYPE tt_prod1.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zat_amdp_in_amdp IMPLEMENTATION.
  METHOD get_prod BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY USING zat_product.
    et_prod = select client, product, bp_role from zat_product;
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
    DATA: lt_prod1 TYPE TABLE OF ty_prod1,
          lt_prod2 TYPE TABLE OF ty_prod2.

    me->get_data(
      IMPORTING
        et_prod2 = lt_prod2
        et_prod1 =  lt_prod1
    ).

    out->write(
      EXPORTING
        data   = lt_prod2
        name   =  'lt_prod2'
*  RECEIVING
*    output =
    ).

    out->write(
      EXPORTING
        data   = lt_prod1
        name   =  'lt_prod1'
*  RECEIVING
*    output =
    ).
  ENDMETHOD.

  METHOD get_data BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY USING zat_amdp_in_amdp=>get_prod zat_product .
    et_prod2 = select client, product, name, category from zat_product;
    CALL "ZAT_AMDP_IN_AMDP=>GET_PROD" (ET_PROD=>:ET_PROD);
    ET_PROD1 = SELECT CLIENT, PRODUCT FROM :ET_PROD;
  ENDMETHOD.

ENDCLASS.
