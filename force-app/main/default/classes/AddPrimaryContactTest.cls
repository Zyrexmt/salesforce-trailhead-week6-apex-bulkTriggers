/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
private class AddPrimaryContactTest {

    @isTest
    static void myUnitTest() {
        List<Account> accounts = new List<Account>();
        for(Integer i = 0; i<50; i++) {
            accounts.add(new Account(Name = 'Conta NY ' + i, BillingState = 'NY'));
            accounts.add(new Account(Name = 'Conta CA ' + i, BillingState = 'CA'));
        }
        insert as user accounts;

        Contact modelo = new Contact(FirstName = 'João', LastName = 'Silva');

        Test.startTest();
        System.enqueueJob(new AddPrimaryContact(modelo, 'CA'));
        Test.stopTest();

        List<Account> accountCA = [SELECT Id, (SELECT Id FROM Contacts) FROM Account WHERE BillingState = 'CA'];
        Assert.areEqual(50, accountCA.size());
        for (Account acc : accountCA) {
            Assert.areEqual(1, acc.Contacts.size(), 'Cada conta CA deve ter 1 contato');
        }
        
    }
}