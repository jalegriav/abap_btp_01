@AbapCatalog.sqlViewName: 'Z_V_INFO_CLN_AJ'
@AbapCatalog.compiler.compareFilter: true 
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Información de Clientes'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view Z_B_INFO_CLN_AJDD
  as select from ztb_clientes_aj
{
  key id_cliente  as IdCliente,
  key tipo_acceso as TipoAcceso,
      nombres     as Nombres,
      apellidos   as Apellidos,
      email       as Email,
      url         as Url
}
