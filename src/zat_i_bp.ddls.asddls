@AbapCatalog.sqlViewName: 'ZAT_IQ_BP'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface view for bp'
@Metadata.ignorePropagatedAnnotations: true
define view zat_i_bp as select from zat_bp
{
    bp_role as CustType,
    company_name as Company
}
