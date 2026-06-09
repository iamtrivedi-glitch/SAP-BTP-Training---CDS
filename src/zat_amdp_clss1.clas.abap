CLASS zat_amdp_clss1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  interfaces if_oo_adt_classrun.
    interfaces if_amdp_marker_hdb.
    types: begin of ty_prod,
          client type mandt,
          product type   ZAT_DE_02_ID,
          bp_role type zat_de_01,
           end of TY_prod,
           tt_prod type table of ty_prod.
*           DATA : lt_prod type TABLE of ty_prod.
  methods get_data AMDP OPTIONS cds SESSION CLIENT DEPENDENT
   EXPORTING value(lt_prod) type tt_prod.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zat_amdp_clss1 IMPLEMENTATION.
  METHOD get_data by DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY USING zat_product.
   lt_prod = select client, product, bp_role from zat_product;

  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
      types: begin of ty_prod,
          client type mandt,
          product type   ZAT_DE_02_ID,
          bp_role type zat_de_01,
           end of TY_prod,
           tt_prod type table of ty_prod.
           DATA : lt_prod type TABLE of ty_prod.

           me->get_data(
             IMPORTING
               lt_prod = lt_prod
           ).

           out->write(
             EXPORTING
               data   = lt_prod
*               name   =
*             RECEIVING
*               output =
           ).





  ENDMETHOD.

ENDCLASS.
