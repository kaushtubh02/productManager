const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
    const { Products } = this.entities;

    // Validation: ProductName is mandatory and UnitPrice must not be negative
    this.before(['CREATE', 'UPDATE'], 'Products', (req) => {
        const { ProductName, UnitPrice } = req.data;

        if (ProductName !== undefined && (!ProductName || ProductName.trim() === '')) {
            req.error(400, 'ProductName is mandatory and cannot be empty.');
        }

        if (UnitPrice !== undefined && UnitPrice < 0) {
            req.error(400, 'UnitPrice cannot be negative.');
        }
    });

    // Custom Action: Mark as Featured
    this.on('markAsFeatured', 'Products', async (req) => {
        const productID = req.params[0];
        const id = productID.ProductID || productID;

        await UPDATE(Products).set({ Featured: true }).where({ ProductID: id });

        const result = await SELECT.one.from(Products).where({ ProductID: id });
        return result;
    });
});
