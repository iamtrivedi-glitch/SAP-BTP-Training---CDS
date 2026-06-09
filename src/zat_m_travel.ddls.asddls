@AbapCatalog.sqlViewName: 'ZAT_QM_TR'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Managed Fiori Travel View'
@Metadata.ignorePropagatedAnnotations: true
define root view ZAT_M_Travel as select from /dmo/travel as travel
composition[0..*] of zat_m_booking as _booking //on $projection.travelid = _booking.travelid
association[1..1] to /DMO/I_Agency as _Agency on $projection.AgencyId = _Agency.AgencyID
association[1..1] to /DMO/I_Customer as _Customer on $projection.CustomerId = _Customer.CustomerID
association[1..1] to I_Currency as _Currency on $projection.CurrencyCode = _Currency.Currency

{
    key travel_id as Travelid,
    agency_id as AgencyId,
    customer_id as CustomerId,
    begin_date as BeginDate,
    end_date as EndDate,
    booking_fee as BookingFee,
    total_price as TotalPrice,
    currency_code as CurrencyCode,
    description as Description,
    status as Status,
    @Semantics.user.createdBy: true
    createdby as Createdby,
    @Semantics.systemDateTime.createdAt: true
    createdat as Createdat,
    @Semantics.user.lastChangedBy: true
    lastchangedby as Lastchangedby,
    @Semantics.systemDateTime.lastChangedAt: true
    lastchangedat as Lastchangedat,
    
    _Agency,
    _Customer,
    _Currency,
    _booking
}
