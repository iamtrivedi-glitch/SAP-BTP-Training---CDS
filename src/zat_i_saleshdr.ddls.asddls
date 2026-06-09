@AbapCatalog.sqlViewName: 'ZAT_IQ_SH'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'sales header'
@Metadata.ignorePropagatedAnnotations: true
define view zat_i_saleshdr as select from zat_so association[1] to zat_bp as _bp
on $projection.Buyer = _bp.bp_id
{
    key zat_so.order_id as OrderId,
    zat_so.order_n0 as OrderN0,
    zat_so.buyer as Buyer,
    zat_so.gross_amount as GrossAmount,
    zat_so.currency as Currency,
   _bp
}
