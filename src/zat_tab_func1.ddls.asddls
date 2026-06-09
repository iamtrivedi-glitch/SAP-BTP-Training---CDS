@EndUserText.label: 'Table Function'
@ClientHandling.type: #CLIENT_DEPENDENT
@ClientHandling.algorithm: #SESSION_VARIABLE

define table function ZAT_TAB_FUNC1
with parameters BP_Role : zat_de_01
returns {
  client : abap.clnt;
//  element_name : element_type;
  bp_id    : zat_de_02_id;
//  bp_role      : zat_de_01;
  company_name : abap.string(256);
  street       : abap.string(256);
  city         : abap.char(80);
  country      : abap.char(2);
  region       : abap.char(3);
}
implemented by method ZAT_TAB_FUNC=>GET_DATA1;