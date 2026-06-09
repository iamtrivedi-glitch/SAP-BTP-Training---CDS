@AbapCatalog.sqlViewName: 'ZAT_IQ_FIN'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'FINAL INTERFACE VIEW FOR ODS'
@Metadata.ignorePropagatedAnnotations: true
define view ZAT_I_SALES_FIN as select from zat_sales_item association[1] to zat_p_product as _prod
on $projection.Product = _prod.Product
association[1] to zat_i_saleshdr as _saleshdr
on $projection.OrderId = _saleshdr.OrderId
{
    key item_id as ItemId,
    order_id as OrderId,
    product as Product,
    qty as Qty,
    uom as Uom,
    amount as Amount,
    _prod.Product as Prod,
    _prod.Category as Category,
    _saleshdr.GrossAmount,
    _saleshdr._bp.country as country,
    _saleshdr._bp.region as region,
  
  _prod,
  _saleshdr
}
