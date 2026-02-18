using InventarioService as service from '../../srv/cat-service';
annotate service.MovimientosInventario with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'botella_ID',
                Value : botella_ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'cantidad',
                Value : cantidad,
            },
            {
                $Type : 'UI.DataField',
                Label : 'fecha_ingreso',
                Value : fecha_ingreso,
            },
            {
                $Type : 'UI.DataField',
                Label : 'lote',
                Value : lote,
            },
            {
                $Type : 'UI.DataField',
                Label : 'observaciones',
                Value : observaciones,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'botella_ID',
            Value : botella_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'cantidad',
            Value : cantidad,
        },
        {
            $Type : 'UI.DataField',
            Label : 'fecha_ingreso',
            Value : fecha_ingreso,
        },
        {
            $Type : 'UI.DataField',
            Label : 'lote',
            Value : lote,
        },
        {
            $Type : 'UI.DataField',
            Label : 'observaciones',
            Value : observaciones,
        },
    ],
);

annotate service.MovimientosInventario with {
    botella @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Botellas',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : botella_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'descripcion',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'capacidad_ml',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'color',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'stock_actual',
            },
        ],
    }
};

annotate service.MovimientosInventario with {
    proveedor @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Proveedores',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : proveedor_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'nombre',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'contacto',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'email',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'telefono',
            },
        ],
    }
};

