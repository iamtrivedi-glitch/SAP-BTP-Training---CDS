@AbapCatalog.sqlViewName: 'ZAT_CQ_SALES'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'sales consumption view'
@Metadata.ignorePropagatedAnnotations: true
define view zat_c_sales as select from ZAT_I_SALES_FIN
{
key Category as Category,
sum (Amount) as TotalSales,
_saleshdr.Currency as Currency
    
}

group by Category, _saleshdr.Currency
