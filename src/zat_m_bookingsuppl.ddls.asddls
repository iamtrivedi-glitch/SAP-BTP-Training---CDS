@AbapCatalog.sqlViewName: 'ZAT_QM_BS'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Managed fiori booking supplement view'
@Metadata.ignorePropagatedAnnotations: true
define view ZAT_M_BookingSuppl as select from /dmo/booksuppl_m as BookingSupplement
association to parent zat_m_booking as _booking on $projection.BookingId = _booking.BookingId and
$projection.TravelId = _booking.TravelId
association[1] to ZAT_M_Travel as _travel on $projection.TravelId = _travel.Travelid
association[1] to /DMO/I_Supplement as _product on $projection.SupplementId = _product.SupplementID
association[1] to /DMO/I_SupplementText as _suppltext on $projection.SupplementId = _suppltext.SupplementID
{
    key travel_id as TravelId,
    key booking_id as BookingId,
    key booking_supplement_id as BookingSupplementId,
    supplement_id as SupplementId,
    price as Price,
    currency_code as CurrencyCode, 
    last_changed_at as LastChangedAt,
    
    _travel,
    _product,
    _suppltext,
    _booking
    
}
