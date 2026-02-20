@AbapCatalog.sqlViewName: 'ZV_CATEG_AJDD'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Categoria'
define view ZC_CATEGORIA_AJDD
  as select from ztb_catego_ajdd
{
  key bi_categ    as Categoria,
      descripcion as Descripcion
}
