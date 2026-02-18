using InventarioService as service from '../../srv/cat-service';
annotate service.Botellas with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'ID',
                Value : ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'descripcion',
                Value : descripcion,
            },
            {
                $Type : 'UI.DataField',
                Label : 'capacidad_ml',
                Value : capacidad_ml,
            },
            {
                $Type : 'UI.DataField',
                Label : 'color',
                Value : color,
            },
            {
                $Type : 'UI.DataField',
                Label : 'stock_actual',
                Value : stock_actual,
            },
            {
                $Type : 'UI.DataField',
                Label : 'stock_minimo',
                Value : stock_minimo,
            },
            {
                $Type : 'UI.DataField',
                Label : 'precio_unitario',
                Value : precio_unitario,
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
            Label : 'ID',
            Value : ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'descripcion',
            Value : descripcion,
        },
        {
            $Type : 'UI.DataField',
            Label : 'capacidad_ml',
            Value : capacidad_ml,
        },
        {
            $Type : 'UI.DataField',
            Label : 'color',
            Value : color,
        },
        {
            $Type : 'UI.DataField',
            Label : 'stock_actual',
            Value : stock_actual,
        },
    ],
);

