@AbapCatalog.sqlViewName: 'ZAT_QFIAGN'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Fiori CDS view'
@Metadata.ignorePropagatedAnnotations: true
define view zat_i_fiori_agency as select from /dmo/agency as Agency association[1] to I_Country as _Country
on $projection.CountryCode = _Country.Country
{
    key Agency.agency_id as AgencyId,
    @Semantics.text: true
    Agency.name as Name,
    Agency.street as Street,
    Agency.postal_code as PostalCode,
    Agency.city as City,
    Agency.country_code as CountryCode,
    Agency.phone_number as PhoneNumber,
    Agency.email_address as EmailAddress,
    Agency.web_address as WebAddress,

  _Country
}
