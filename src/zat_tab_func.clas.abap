CLASS zat_tab_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  interfaces: if_amdp_marker_hdb.
  interfaces: if_oo_adt_classrun.
  types: t_bp TYPE  zat_bp,
         tt_bp type table of t_bp.
         DATA : tt_bp1 TYPE table of t_bp.
         data: lt_bp TYPE table of zat_bp.
*  class-methods get_data for TABLE FUNCTION ZAT_TAB_FUNC1 .
  CLASS-METHODS get_data1 for TABLE FUNCTION ZAT_TAB_FUNC1.
*  importing value(BP_ROLE) TYPE zat_de_01
*   RETURNING VALUE(ET_DATA) TYPE tt_bp.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zat_tab_func IMPLEMENTATION.
method get_data1 by database FUNCTION FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY using ZAT_BP.
return select
  client, bp_id, company_name, street, city, country, region
  from ZAT_BP where client = SESSION_CONTEXT('CDS_CLIENT') and bp_role = :bp_role;
endmethod.

  METHOD if_oo_adt_classrun~main.

    select * from zat_tab_func1(  bp_role = '00' ) into table @data(lt_data).
*    ENDSELECT.

       out->write(
      EXPORTING
        data   =  lt_data
        name   =  'results'
*      RECEIVING
*        output =
    ).
  ENDMETHOD.

ENDCLASS.
