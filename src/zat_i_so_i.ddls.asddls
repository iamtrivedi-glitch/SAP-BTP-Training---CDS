@AbapCatalog.sqlViewName: 'ZAT_IQ_SI'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'soitem'
@Metadata.ignorePropagatedAnnotations: true
define view zat_i_so_i as select from zat_sales_item association[1] to zat_so as _so1
on $projection.order_id = _so1.order_id  
{
    key item_id as ItemId,
    order_id,
    product as Product,
    qty as Qty,
    uom as Uom,
    amount as Amount,
    currency as Currency,
    _so1.buyer,
    _so1.gross_amount,
    
    _so1
}
