@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view for zat_m_booking view'
@Metadata.ignorePropagatedAnnotations: true
// for displaying header info
@UI.headerInfo.typeName: 'Booking'
@UI.headerInfo.typeNamePlural: 'Bookings'
define view entity ZAT_M_APPROV_BOOKING as projection on zat_m_booking
{
// below semantics for taking to the detail screen (a single tab) if a record is clicked on the table data
// for creating more tabs, in UI.facet after closing curly bracket put comma and start details for the other tabs.
      @UI.facet:[{id:'Booking', position: 10, label: 'Booking', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE}, {
// when we use type: #LINEITEM_REFERENCE, it means displaying the data through association which is given in target element   
      id:'BookingSupp', position: 20, label: 'Booking Suppliments', purpose: #STANDARD, type: #LINEITEM_REFERENCE, targetElement: '_booksuppl'}]
      
      
      @UI.lineItem:[{position: 10}]
      @UI.identification: [{ position: 10 }]
    key TravelId,
          @UI.identification: [{ position: 20 }]
          @UI.lineItem:[{position: 20}]
    key BookingId,
          @UI.identification: [{ position: 30 }]
          @UI.lineItem:[{position: 30}]
    BookingDate,
          @UI.identification: [{ position: 40 }]
          @UI.lineItem:[{position: 40}]
    CustomerId,
          @UI.identification: [{ position: 50 }]
          @UI.lineItem:[{position: 50}]
    CarrierId,
          @UI.identification: [{ position: 60 }]
          @UI.lineItem:[{position: 60}]
    ConnectionId,
          @UI.identification: [{ position: 70 }]
          @UI.lineItem:[{position: 70}]
    FlightDate,
          @UI.identification: [{ position: 80 }]
          @UI.lineItem:[{position: 80}]
    @Semantics.amount.currencyCode: 'CurrencyCode'
    FlightPrice,
          @UI.lineItem:[{position: 90}]
    CurrencyCode,
    /* Associations */
    _booksuppl,
    _carrier,
    _connection,
    _Customer,
    _travel: redirected to parent ZAT_M_APPROV_TRAVEL
}
