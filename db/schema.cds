namespace productmanager;

entity Products {
    key ProductID    : Integer;
    ProductName      : String(100) @mandatory;
    UnitPrice        : Decimal(10, 2);
    UnitsInStock     : Integer;
    Category         : String(50);
    Discontinued     : Boolean default false;
    Featured         : Boolean default false;
}
