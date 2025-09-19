@EndUserText.label: 'Material Group for Gate Entry'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_MaterialGroupForGat
  as select from ZGE_MATKL
  association to parent ZI_MaterialGroupForGat_S as _MaterialGroupForAll on $projection.SingletonID = _MaterialGroupForAll.SingletonID
{
  key MATERIAL_GROUP as MaterialGroup,
  MATERIALGROUPTEXT as Materialgrouptext,
  @Semantics.systemDateTime.lastChangedAt: true
  LAST_CHANGED_AT as LastChangedAt,
  @Consumption.hidden: true
  1 as SingletonID,
  _MaterialGroupForAll
}
