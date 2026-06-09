@AbapCatalog.sqlViewName: 'ZAT_QFITRAV'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for unmanaged Fiori'
@Metadata.ignorePropagatedAnnotations: true
@UI.headerInfo.typeName: 'Single Record'
@UI.headerInfo.typeNamePlural: 'Multiple Records'
define root view zat_c_travel_fiori
  as select from /dmo/travel as Travel
  association [1] to zat_i_fiori_agency  as _Agency   on $projection.AgencyId = _Agency.AgencyId
  association [1] to zat_view_fiori_cust as _Customer on $projection.CustomerId = _Customer.CustomerId
  association [1] to I_Currency          as _Currency on $projection.CurrencyCode = _Currency.Currency
{
      @UI.lineItem: [{ position: 10 }]
  key travel_id     as TravelId,
      @UI.lineItem: [{ position: 30 }]
      @EndUserText.label: 'Agency Number'
      @UI.facet:[{position: 10,label: 'Details', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE}]
      @UI.selectionField: [{ position: 10}]
      @UI.identification: [{position: 20 }]
      @ObjectModel.text.association: '_Agency'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAT_I_FIORI_AGENCY', element: 'AgencyId' } }]
      agency_id     as AgencyId,

      @UI.lineItem: [{ position: 20 }]
      @UI.selectionField: [{ position: 20}]
      @UI.identification: [{position: 10 }]
      @ObjectModel.text.association: '_Customer'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAT_VIEW_FIORI_CUST', element: 'CustomerId' } }]
      customer_id   as CustomerId,
      @UI.identification: [{position: 30 }]
      begin_date    as BeginDate,
      @UI.identification: [{position: 40 }]
      end_date      as EndDate,
      @UI.lineItem: [{ position: 40 }]
      @UI.identification: [{position: 50 }]
      booking_fee   as BookingFee,
      @UI.identification: [{position: 60 }]
      @UI.lineItem: [{ position: 50, label: 'Pricce' }]
//      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price   as TotalPrice,
      @UI.identification: [{position: 70 }]
      @UI.lineItem: [{ position: 60 }]
      currency_code as CurrencyCode,
      @UI.identification: [{position: 80 }]
      description   as Description,
      @UI.identification: [{position: 90 }]
      status        as Status,
      _Agency,
      _Customer,
      _Currency


}
