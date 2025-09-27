@isTest
public class PartProductSyncTests {

    @testSetup
    static void setup() {
        Product2 existingProd = new Product2(Name = 'Test Widget', ProductCode = 'TW-001', IsActive = true);
        insert existingProd;

        List<SQX_Part__c> parts = new List<SQX_Part__c>();
        parts.add(new SQX_Part__c(Name = 'Test Widget', Part_Number__c = 'TW-001', Active__c = true));
        parts.add(new SQX_Part__c(Name = 'New Gadget', Part_Number__c = 'NG-002', Active__c = true));
        parts.add(new SQX_Part__c(Name = 'Inactive Part', Part_Number__c = 'IP-003', Active__c = false));
        insert parts;
    }

    @isTest
    static void testSyncsExistingProduct() {
        Test.startTest();
        Database.executeBatch(new PartProductSyncBatch());
        Test.stopTest();

        SQX_Part__c matchedPart = [SELECT Product__c FROM SQX_Part__c WHERE Name = 'Test Widget'];
        System.assertNotEquals(null, matchedPart.Product__c, 'Should have linked to the existing product.');
    }

    @isTest
    static void testCreatesNewProduct() {
        Test.startTest();
        Database.executeBatch(new PartProductSyncBatch());
        Test.stopTest();

        SQX_Part__c newPart = [SELECT Product__c FROM SQX_Part__c WHERE Name = 'New Gadget'];
        System.assertNotEquals(null, newPart.Product__c, 'Should have created a new product and linked it.');

        Integer newProductCount = [SELECT COUNT() FROM Product2 WHERE Name = 'New Gadget'];
        System.assertEquals(1, newProductCount, 'A new product should have been created.');
    }
    
    @isTest
    static void testIgnoresInactivePart() {
        Test.startTest();
        Database.executeBatch(new PartProductSyncBatch());
        Test.stopTest();

        SQX_Part__c inactivePart = [SELECT Product__c FROM SQX_Part__c WHERE Name = 'Inactive Part'];
        System.assertEquals(null, inactivePart.Product__c, 'Inactive parts should be ignored.');
    }
}