@AbapCatalog.sqlViewName: 'ZAT_CDS_SQL_DD1'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'test CDS Data Definition'
@Metadata.ignorePropagatedAnnotations: true

define view ZAT_CDS_DATA_DEF1 as select from zat_bp
{
    bp_role,
    company_name,
    concat (concat ( concat (bp_id, city), country), region ) as address
    
}
