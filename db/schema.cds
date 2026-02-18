namespace sap.inventario.botellas;

using { managed, cuid } from '@sap/cds/common';

/**
 * Catálogo de tipos de botellas (ej. Cerveza 330ml, Vino 750ml, etc.)
 */
entity Botellas : managed {
  key ID          : String(20); // Código SKU o EAN
  descripcion     : String(100);
  capacidad_ml    : Integer;
  color           : String(20); // Verde, Ámbar, Transparente
  stock_actual    : Decimal(15, 2);
  stock_minimo    : Decimal(15, 2);
  precio_unitario : Decimal(15, 2);
  ingresos        : Composition of many Ingresos on ingresos.botella = $self;
}

/**
 * Proveedores de envases
 */
entity Proveedores : managed {
  key ID    : UUID;
  nombre    : String(100);
  contacto  : String(100);
  email     : String(100);
  telefono  : String(20);
}

/**
 * Registro de Ingresos de Inventario
 */
entity Ingresos : cuid, managed {
  botella      : Association to Botellas;
  proveedor    : Association to Proveedores;
  cantidad     : Decimal(15, 2);
  fecha_ingreso: Date;
  lote         : String(50);
  observaciones: String(255);
}