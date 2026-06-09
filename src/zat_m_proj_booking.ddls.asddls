@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view for zat_m_booking view'
@Metadata.ignorePropagatedAnnotations: true
// for displaying header info
@UI.headerInfo.typeName: 'Booking'
@UI.headerInfo.typeNamePlural: 'Bookings'
define view entity zat_m_proj_booking as projection on zat_m_booking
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
//  use below senmatics for F4 help
      @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_customer', element: 'CustomerId' } }]        
// to show customer name along with customer id in the output following steps to be done
// create an alias for the first name or last name that you want to display and then use objectmodel semantics   
@ObjectModel.text.element: [ 'CustomerName' ]         
    CustomerId,
    _Customer.FirstName as CustomerName,          
//    CustomerId,
          @UI.identification: [{ position: 50 }]
          @UI.lineItem:[{position: 50}]
         @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_Carrier', element: 'AirlineID' } }]   
         @ObjectModel.text.element: [ 'CarrierName' ]        
    CarrierId,
        _carrier.Name as CarrierName,       
          @UI.identification: [{ position: 60 }]
          @UI.lineItem:[{position: 60}]
                   @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_Carrier', element: 'ConnectionId' },
                   additionalBinding: [{ localElement: 'CarrierId', element: 'AirlineID' }]
                    }] 

//  in airline id is there in the screen and you hit f4 for flight numbers only flight number related to airline name should be displayed, 
// and ot flight numbers of all airlines. to achieve this, do additional binding  


         @ObjectModel.text.element: [ 'ConnectId' ]  
    ConnectionId,
        _connection.ConnectionID as ConnectId,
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
    _booksuppl: redirected to composition child ZAT_M_PROJ_BOOKINGSUPPL,
    _carrier,
    _connection,
    _Customer,
    _travel: redirected to parent ZAT_M_proj_travel
}
