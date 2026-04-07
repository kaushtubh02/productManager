sap.ui.define([], function () {
    "use strict";

    /**
     * Stock level color coding:
     *   > 50  → High   (Success / Green)
     *   > 10  → Medium (Warning / Yellow)
     *   > 0   → Low    (Error   / Red)
     *   === 0 → Out of Stock (Error / Red)
     */
    return {
        formatStockLevel: function (unitsInStock) {
            if (unitsInStock > 50) {
                return "High";
            } else if (unitsInStock > 10) {
                return "Medium";
            } else if (unitsInStock > 0) {
                return "Low";
            }
            return "Out of Stock";
        },

        formatStockState: function (unitsInStock) {
            if (unitsInStock > 50) {
                return "Success";   // Green
            } else if (unitsInStock > 10) {
                return "Warning";   // Yellow
            }
            return "Error";         // Red
        }
    };
});
