@AbapCatalog.sqlViewName: 'ZV_CLIENTES_AJDD'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Clientes'
@Metadata.allowExtensions: true
define view ZC_CLIENTES_AJDD
  as select from ztb_clientes_aj  as clientes
    inner join   ztb_clnts_lib_aj as clnts on clnts.id_cliente = clientes.id_cliente
{
  key clnts.id_libro       as IdLibro,
  key clientes.id_cliente  as IdCliente,
  key clientes.tipo_acceso as Acceso,
      clientes.nombres     as Nombre,
      clientes.apellidos   as Apellido,
      clientes.email       as Email,
      clientes.url         as Imagen,
      concat_with_space(clientes.nombres, clientes.apellidos, 1) as NombreCompleto
}
