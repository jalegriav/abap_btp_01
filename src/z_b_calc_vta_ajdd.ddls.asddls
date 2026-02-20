@AbapCatalog.sqlViewName: 'Z_V_INFO_CTD_LB'
@AbapCatalog.compiler.compareFilter: true 
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Calculo de Libros x Cliente'
@Metadata.ignorePropagatedAnnotations: true
define view Z_B_CALC_VTA_AJDD as select from ztb_clnts_lib_aj
{
  key id_libro,
      count( distinct id_cliente ) as total_libros
}
group by id_libro
   
