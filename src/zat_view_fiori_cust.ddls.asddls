@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view for fiori app'
@Metadata.ignorePropagatedAnnotations: true
define view entity zat_view_fiori_cust as select from /dmo/customer association[1] to I_Country as _country
on $projection.CountryCode = _country.Country
{
key /dmo/customer.customer_id as CustomerId,
@Semantics.text: true
/dmo/customer.first_name as FirstName,
/dmo/customer.last_name as LastName,
/dmo/customer.title as Title,
/dmo/customer.street as Street,
/dmo/customer.postal_code as PostalCode,
/dmo/customer.city as City,
/dmo/customer.country_code as CountryCode,
/dmo/customer.phone_number as PhoneNumber,
/dmo/customer.email_address as EmailAddress,

_country
}
