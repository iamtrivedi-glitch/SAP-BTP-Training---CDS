@AbapCatalog.sqlViewName: 'ZAT_PQ_PROD'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'product view'
@Metadata.ignorePropagatedAnnotations: true
define view zat_p_product as select from zat_product
{
    key product as Product,
    bp_role as BpRole,
    name as Name,
    category as Category,
    price as Price,
    currency as Currency,
    discount as Discount
}
