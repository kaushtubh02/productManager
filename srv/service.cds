using { productmanager } from '../db/schema';

service ProductManagerService @(path: '/odata/v4/productmanager') {
    entity Products as projection on productmanager.Products
        actions {
            action markAsFeatured() returns Products;
        };
}
