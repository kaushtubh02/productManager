sap.ui.define([
    "sap/m/MessageToast",
    "sap/m/MessageBox"
], function (MessageToast, MessageBox) {
    "use strict";

    return {
        onMarkAsFeatured: function (oBindingContext, aSelectedContexts) {
            if (!aSelectedContexts || aSelectedContexts.length === 0) {
                MessageBox.warning("Please select at least one product.");
                return;
            }

            var aPromises = aSelectedContexts.map(function (oContext) {
                var oAction = oContext.getModel().bindContext(
                    "ProductManagerService.markAsFeatured(...)",
                    oContext
                );
                return oAction.execute();
            });

            Promise.all(aPromises).then(function () {
                MessageToast.show("Product(s) marked as featured successfully.");
            }).catch(function (oError) {
                MessageBox.error("Failed to mark product as featured: " + oError.message);
            });
        }
    };
});
