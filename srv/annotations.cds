using { ProductManagerService } from './service';

annotate ProductManagerService.Products with @(

    UI.HeaderInfo: {
        TypeName       : 'Product',
        TypeNamePlural : 'Products',
        Title          : { Value: ProductName },
        Description    : { Value: Category }
    },

    UI.SelectionFields: [
        ProductName,
        Category,
        UnitPrice
    ],

    UI.LineItem: [
        { $Type: 'UI.DataField', Value: ProductID,     Label: 'Product ID' },
        { $Type: 'UI.DataField', Value: ProductName,    Label: 'Product Name' },
        { $Type: 'UI.DataField', Value: UnitPrice,      Label: 'Unit Price' },
        { $Type: 'UI.DataField', Value: UnitsInStock,   Label: 'Units In Stock' },
        { $Type: 'UI.DataField', Value: Category,       Label: 'Category' },
        { $Type: 'UI.DataField', Value: Featured,       Label: 'Featured' }
    ],

    UI.FieldGroup #ProductDetails: {
        $Type: 'UI.FieldGroupType',
        Data : [
            { $Type: 'UI.DataField', Value: ProductID,     Label: 'Product ID' },
            { $Type: 'UI.DataField', Value: ProductName,    Label: 'Product Name' },
            { $Type: 'UI.DataField', Value: UnitPrice,      Label: 'Unit Price' },
            { $Type: 'UI.DataField', Value: UnitsInStock,   Label: 'Units In Stock' },
            { $Type: 'UI.DataField', Value: Category,       Label: 'Category' },
            { $Type: 'UI.DataField', Value: Featured,       Label: 'Featured' },
            { $Type: 'UI.DataField', Value: Discontinued,   Label: 'Discontinued' }
        ]
    },

    UI.Facets: [
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'ProductDetailsFacet',
            Label  : 'Product Details',
            Target : '@UI.FieldGroup#ProductDetails'
        }
    ]
);

annotate ProductManagerService.Products with {
    ProductID    @(Common.Label : 'Product ID');
    ProductName  @(
        Common.Label : 'Product Name',
        Core.Computed: false
    );
    UnitPrice    @(
        Common.Label         : 'Unit Price',
        Measures.ISOCurrency : 'USD'
    );
    UnitsInStock @(Common.Label : 'Units In Stock');
    Category     @(Common.Label : 'Category');
    Featured     @(Common.Label : 'Featured');
    Discontinued @(Common.Label : 'Discontinued');
};
