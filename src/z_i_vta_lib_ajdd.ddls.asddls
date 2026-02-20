@AbapCatalog.sqlViewName: 'Z_V_VTLIB_AJDD'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Venta de Libros'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view Z_I_VTA_LIB_AJDD
  as select from ztb_libros_ajdd as libros
  association [0..1] to Z_B_CALC_VTA_AJDD as _vtalibros on libros.id_libro = _vtalibros.id_libro
  association [1]    to Z_B_INFO_CTG_AJDD as _categoria on libros.bi_categ = _categoria.IDCateg
  association [0..*] to ztb_clnts_lib_aj  as _clientes  on libros.id_libro = _clientes.id_libro
{
  key libros.id_libro        as IdLibro,
  key libros.bi_categ        as BiCateg,
      _categoria.Descripcion as Descripcion,
      _categoria.TipoAcceso  as TipoAcceso,
      libros.titulo          as Titulo,
      libros.autor           as Autor,
      libros.editorial       as Editorial,
      libros.idioma          as Idioma,
      libros.paginas         as Paginas,
      libros.precio          as Precio,
      libros.moneda          as Moneda,
      libros.formato         as Formato,
      libros.url             as Url,
      _vtalibros.total_libros as totLibros,
      case
      when _vtalibros.total_libros <= 0                 then 1  // 0 - neutral  - gris
      when _vtalibros.total_libros between 1 and 30     then 2  // 1 - negativo - rojo
      when _vtalibros.total_libros between 31 and 90    then 2  // 2 - critico  - amarillo
      when _vtalibros.total_libros > 90                 then 3  // 3 - positivo - verde
      else  0 end            as vtaLibros,
      _clientes
}
