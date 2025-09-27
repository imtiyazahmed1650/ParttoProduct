public class PartProductSyncBatch implements Database.Batchable<sObject> {

    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT Id, Name, Part_Number__c FROM SQX_Part__c WHERE Active__c = true AND Product__c = null'
        );
    }

    public void execute(Database.BatchableContext bc, List<SQX_Part__c> scope) {
        Set<String> partNames = new Set<String>();
        Set<String> partNumbers = new Set<String>();

        for (SQX_Part__c part : scope) {
            partNames.add(part.Name);
            partNumbers.add(part.Part_Number__c);
        }

        Map<String, Id> existingProductMap = new Map<String, Id>();
        for (Product2 prod : [
            SELECT Id, Name, ProductCode FROM Product2
            WHERE Name IN :partNames AND ProductCode IN :partNumbers
        ]) {
            existingProductMap.put(prod.Name + prod.ProductCode, prod.Id);
        }

        List<Product2> newProducts = new List<Product2>();
        List<SQX_Part__c> partsToUpdate = new List<SQX_Part__c>();

        for (SQX_Part__c part : scope) {
            String key = part.Name + part.Part_Number__c;
            if (existingProductMap.containsKey(key)) {
                part.Product__c = existingProductMap.get(key);
                partsToUpdate.add(part);
            } else {
                newProducts.add(new Product2(
                    Name = part.Name,
                    ProductCode = part.Part_Number__c,
                    IsActive = true
                ));
            }
        }
        //System.debug('New Products to Insert: ' + newProducts);
        if (!newProducts.isEmpty())
        insert newProducts;

        Map<String, Id> newProductMap = new Map<String, Id>();
        for(Product2 prod : newProducts){
            newProductMap.put(prod.Name + prod.ProductCode, prod.Id);
        }

        for (SQX_Part__c part : scope) {
            String key = part.Name + part.Part_Number__c;
            if (newProductMap.containsKey(key)) {
                part.Product__c = newProductMap.get(key);
                partsToUpdate.add(part);
            }
        }
        //System.debug('Parts to Update: ' + partsToUpdate);
        if (!partsToUpdate.isEmpty())
        update partsToUpdate;
    }

    public void finish(Database.BatchableContext bc) {
        System.debug('Part to Product Sync Batch finished successfully.');
    }
}