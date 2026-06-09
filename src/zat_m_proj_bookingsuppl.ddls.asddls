@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'pROJECTION VIEW FOR ZAT_M_BOOKINGSUPPL'
@Metadata.ignorePropagatedAnnotations: true

// for displaying header info
@UI.headerInfo.typeName: 'Booking Suppliment'
@UI.headerInfo.typeNamePlural: 'Booking Suppliments'


define view entity ZAT_M_PROJ_BOOKINGSUPPL as projection on ZAT_M_BookingSuppl
{

     @UI.facet:[{id:'BookingS', position: 10, label: 'Booking Suppliment', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE}]
     
    @UI.identification: [{position: 10  }] 
                    @UI.lineItem: [{ position: 10 }]     
    key TravelId,
        @UI.identification: [{position: 20  }] 
                    @UI.lineItem: [{ position: 20 }]
    key BookingId,
        @UI.identification: [{position: 30  }] 
                    @UI.lineItem: [{ position: 30 }]
    key BookingSupplementId,
        @UI.identification: [{position: 40  }] 
                    @UI.lineItem: [{ position: 40 }]
    SupplementId,
    @Semantics.amount: {
        currencyCode: 'CurrencyCode'
    }
    Price,
        @UI.identification: [{position: 50  }] 
                    @UI.lineItem: [{ position: 50 }]
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _booking: redirected to parent zat_m_proj_booking,
    _product,
    _suppltext,
    _travel
}
