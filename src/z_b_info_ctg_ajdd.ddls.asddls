@AbapCatalog.sqlViewName: 'Z_V_INFO_CTG_AJ'
@AbapCatalog.compiler.compareFilter: true 
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Información de Categorias'
@Metadata.ignorePropagatedAnnotations: true
define view Z_B_INFO_CTG_AJDD
  as select from ztb_catego_ajdd  as a
    inner join   ztb_acc_categ_aj as b on b.bi_categ = a.bi_categ
{
  key a.bi_categ    as IDCateg,
      a.descripcion as Descripcion,
      b.tipo_acceso as TipoAcceso
}
