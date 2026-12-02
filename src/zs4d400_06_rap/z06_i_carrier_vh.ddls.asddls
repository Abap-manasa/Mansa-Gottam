@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'value help'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_I_CARRIER_VH as select from /dmo/carrier
{
     @UI.lineItem: [{position: 10  }]
    key carrier_id as CarrierID,
    
    @UI.lineItem: [{position: 20  }]
    name as name
}
