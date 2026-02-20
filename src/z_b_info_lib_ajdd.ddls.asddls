@AbapCatalog.sqlViewName: 'Z_V_INFO_LIB_AJ'
@AbapCatalog.compiler.compareFilter: true 
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Información de Libros'
@Metadata.ignorePropagatedAnnotations: true
define view Z_B_INFO_LIB_AJDD
  as select from ztb_libros_ajdd
{
  key id_libro  as IDLibro,
  key bi_categ  as IDCategoria,
      titulo    as Titulo,
      autor     as Autor,
      editorial as Editorial,
      idioma    as Idioma,
      paginas   as Paginas,
      precio    as Precio,
      moneda    as Moneda,
      formato   as Formado,
      url       as URL
}
