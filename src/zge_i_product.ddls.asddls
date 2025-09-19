@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Product'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #A,
    sizeCategory: #M,
    dataClass: #MIXED
}
define view entity ZGE_I_Product
  as select from I_Product
  association [0..1] to I_ProductText as _Desc on  $projection.Material = _Desc.Product
                                               and _Desc.Language       = $session.system_language
{
  key cast( Product as matnr preserving type )      as Material,
      _Desc.ProductName                             as MaterialDescription,
      cast( ProductType as mtart preserving type  ) as MaterialType,
      cast( BaseUnit as meins preserving type )     as BaseUnit

}
