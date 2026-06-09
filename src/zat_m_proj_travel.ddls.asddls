@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view for zat_m_travel view'
@Metadata.ignorePropagatedAnnotations: true
// for displaying header info
@UI.headerInfo.typeName: 'Travel Detail'
@UI.headerInfo.typeNamePlural: 'Travel Details'
define root view entity ZAT_M_proj_travel as projection on ZAT_M_Travel
{
// below semantics for taking to the detail screen (a single tab) if a record is clicked on the table data
// for creating more tabs, in UI.facet after closing curly bracket put comma and start details for the other tabs.
      @UI.facet:[{id:'Travel', position: 10, label: 'Travel Details', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE}, {
      id:'Booking', position: 80, label: 'Booking Details', purpose: #STANDARD, type: #LINEITEM_REFERENCE, targetElement: '_booking'}]
// when we use type: #LINEITEM_REFERENCE, it means displaying the data through association which is given in target element 
//    the fields which you want to display in the above created tab for type: #IDENTIFICATION_REFERENCE, below semnatics is used.
@UI.identification: [{position: 10  }] 
          @UI.selectionField: [{ position: 10}] 
    key Travelid,
    @UI.identification: [{position: 20  }] 
//    below semantic for making field a part of selection screen with its position
          @UI.selectionField: [{ position: 10}] 
//  below smenatic for making this filed visible in the tabledisplay after passing selection and clicking go with position       
                @UI.lineItem: [{ position: 20 }]
//  use below senmatics for F4 help
      @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_Agency', element: 'AgencyId' } }]      
          @ObjectModel.text.element: [ 'AgencyName' ]        
  AgencyId,
    _Agency.Name as AgencyName,

      
    @UI.identification: [{position: 30  }] 
    //  For Adding custom button on UI, in any of the UI.lineitems anotation, pass the value of type, dataaction and label
                    @UI.lineItem: [{ position: 30, type: #FOR_ACTION, dataAction: 'createTravelBytemplate', label: 'Copy Record' }]

              @UI.selectionField: [{ position: 20}] 
//  use below senmatics for F4 help
      @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_customer', element: 'CustomerId' } }]        
// to show customer name along with customer id in the output following steps to be done
// create an alias for the first name or last name that you want to display and then use objectmodel semantics   
@ObjectModel.text.element: [ 'CustomerName' ]         
    CustomerId,
    _Customer.FirstName as CustomerName,
    @UI.identification: [{position: 40  }] 
                    @UI.lineItem: [{ position: 40 }]
    BeginDate,
    @UI.identification: [{position: 50  }] 
                    @UI.lineItem: [{ position: 50 }]
    EndDate,
    @UI.identification: [{position: 60  }] 
//    below semantics is for assigning type of currenct to the amount field as we do in se11 tables
    @Semantics.amount.currencyCode: 'CurrencyCode'
                    @UI.lineItem: [{ position: 60 }]
    BookingFee,
    @UI.identification: [{position: 70  }] 
                    @UI.lineItem: [{ position: 70 }]
       @Semantics.amount.currencyCode: 'CurrencyCode'
    TotalPrice,
    @UI.identification: [{position: 80  }] 
                    @UI.lineItem: [{ position: 80 }]
    CurrencyCode,
    @UI.identification: [{position: 90  }] 
                    @UI.lineItem: [{ position: 90 }]
    Description,
    @UI.identification: [{position: 100  }] 
                    @UI.lineItem: [{ position: 100 }]
    Status,
    Createdby,
    Createdat,
    Lastchangedby,
    Lastchangedat,
    /* Associations */
    _Agency,
    _booking: redirected to composition child zat_m_proj_booking,
    _Currency,
    _Customer
}
