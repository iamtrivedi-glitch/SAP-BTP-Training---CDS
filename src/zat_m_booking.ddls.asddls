@AbapCatalog.sqlViewName: 'ZAT_QM_BK'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'fiori mananged view booking'
@Metadata.ignorePropagatedAnnotations: true
define view zat_m_booking as select from /dmo/booking as booking 
composition[0..*] of ZAT_M_BookingSuppl as _booksuppl
association to parent ZAT_M_Travel as _travel on $projection.TravelId = _travel.Travelid 
association[1..1] to /DMO/I_Customer as _Customer on $projection.CustomerId = _Customer.CustomerID
association[1..1] to /DMO/I_Carrier as _carrier on $projection.CarrierId = _carrier.AirlineID
association[1..1] to /DMO/I_Connection as _connection on $projection.ConnectionId = _connection.ConnectionID
{
    key travel_id as TravelId,
    key booking_id as BookingId,
    booking_date as BookingDate,
    customer_id as CustomerId,
    carrier_id as CarrierId,
    connection_id as ConnectionId,
    flight_date as FlightDate,
    flight_price as FlightPrice,
    currency_code as CurrencyCode,
    
    _Customer,
    _carrier,
    _connection,
    _travel,
    _booksuppl
    
}
