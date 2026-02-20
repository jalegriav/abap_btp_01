@AbapCatalog.sqlViewName: 'ZV_LIBROS_AJDD'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Libros'
@Search.searchable: true
@Metadata.allowExtensions: true
define view ZC_LIBROS_AJDD
  as select from    ztb_libros_ajdd   as libros
    inner join      ztb_catego_ajdd   as catego on libros.bi_categ = catego.bi_categ
    left outer join ZC_CLNTS_LIB_AJDD as ventas on libros.id_libro = ventas.id_libro
  association [0..*] to ZC_CLIENTES_AJDD as _Clientes on $projection.IdLibro = _Clientes.IdLibro
{
  key libros.id_libro    as IdLibro,
      libros.titulo      as Titulo,
      libros.bi_categ    as Categoria,
      libros.autor       as Autor,
      libros.editorial   as Editorial,
      libros.idioma      as Idioma,
      libros.paginas     as Paginas,
      @Semantics.amount.currencyCode: 'moneda'
      libros.precio      as Precio,
      case
      when ventas.ventas < 1 then 0
      when ventas.ventas = 1 then 1
      when ventas.ventas = 2 then 2
      when ventas.ventas < 2 then 3
      else 0
      end                as Ventas,
      case ventas.ventas
      when 0 then ''
      else ''
      end                as Text,
      @Semantics.currencyCode: true
      libros.moneda      as Moneda,
      libros.formato     as Formato,
      catego.descripcion as Descripcion,
      libros.url         as Imagen,
      _Clientes
}
