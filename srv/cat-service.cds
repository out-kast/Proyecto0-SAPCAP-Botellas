using { sap.inventario.botellas as my } from '../db/schema';

service InventarioService {

    /**
     * Exponemos las botellas con una vista que podría incluir 
     * cálculos rápidos en el futuro.
     */
    @odata.draft.enabled
    entity Botellas as projection on my.Botellas;

    /**
     * Solo lectura para proveedores desde este servicio 
     * (o puedes quitar el @readonly si quieres editarlos aquí).
     */
    @readonly
    entity Proveedores as projection on my.Proveedores;

    /**
     * Los ingresos suelen ser registros históricos que no se borran,
     * por eso los exponemos para inserción y consulta.
     */
    entity MovimientosInventario as projection on my.Ingresos;

}