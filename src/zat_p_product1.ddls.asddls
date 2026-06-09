@AbapCatalog.sqlViewName: 'ZAT_PQ_PROD1'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'product view'
@Metadata.ignorePropagatedAnnotations: true
define view ZAT_P_PRODUCT1 as select from zat_product
{
    key product as Product,
    bp_role as BpRole,
    name as Name,
    category as Category,
    price as Price,
    currency as Currency,
    discount as Discount
}
