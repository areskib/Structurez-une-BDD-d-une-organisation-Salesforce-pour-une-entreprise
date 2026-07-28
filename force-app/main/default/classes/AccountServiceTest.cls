@isTest
private class AccountServiceTest {

    @isTest
    static void testCreateAccount() {
        Account acc = new Account(Name = 'Test CRUD Account');

        Test.startTest();
        AccountService.createAccount(acc);
        Test.stopTest();

        Account result = [SELECT Id, Name FROM Account WHERE Id = :acc.Id];
        System.assertEquals('Test CRUD Account', result.Name);
    }

    @isTest
    static void testGetAccounts() {
        insert new Account(Name = 'Account List Test');

        Test.startTest();
        List<Account> accounts = AccountService.getAccounts();
        Test.stopTest();

        System.assert(!accounts.isEmpty(), 'La liste des Accounts ne devrait pas être vide.');
    }

    @isTest
    static void testGetAccountById() {
        Account acc = new Account(Name = 'Account ById Test');
        insert acc;

        Test.startTest();
        Account result = AccountService.getAccountById(acc.Id);
        Test.stopTest();

        System.assertNotEquals(null, result, 'Un Account aurait dû être trouvé.');
        System.assertEquals('Account ById Test', result.Name);
    }

    @isTest
    static void testUpdateAccount() {
        Account acc = new Account(Name = 'Before Update');
        insert acc;

        acc.Name = 'After Update';

        Test.startTest();
        AccountService.updateAccount(acc);
        Test.stopTest();

        Account result = [SELECT Name FROM Account WHERE Id = :acc.Id];
        System.assertEquals('After Update', result.Name);
    }

    @isTest
    static void testDeleteAccount() {
        Account acc = new Account(Name = 'To Delete');
        insert acc;

        Test.startTest();
        AccountService.deleteAccount(acc.Id);
        Test.stopTest();

        List<Account> result = [SELECT Id FROM Account WHERE Id = :acc.Id];
        System.assertEquals(0, result.size(), 'L\'Account aurait dû être supprimé.');
    }
}