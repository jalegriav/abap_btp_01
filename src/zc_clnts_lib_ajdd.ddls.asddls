@AbapCatalog.sqlViewName: 'ZV_CLNTS_LIB_AJ'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ventas'
define view ZC_CLNTS_LIB_AJDD
  as select from ztb_clnts_lib_aj
{
  key id_libro,
      count(distinct id_cliente) as ventas
}
group by
  id_libro
