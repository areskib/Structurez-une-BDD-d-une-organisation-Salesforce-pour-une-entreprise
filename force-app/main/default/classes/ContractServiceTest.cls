@isTest
private class ContractServiceTest {

    @isTest
    static void testCreateContract() {
        Account acc = new Account(Name = 'Contract Test Account');
        insert acc;

        Contract ctr = new Contract(
            AccountId = acc.Id,
            Status = 'Draft',
            StartDate = Date.today()
        );

        Test.startTest();
        ContractService.createContract(ctr);
        Test.stopTest();

        Contract result = [SELECT Id, Status FROM Contract WHERE Id = :ctr.Id];
        System.assertEquals('Draft', result.Status);
    }

    @isTest
    static void testGetContracts() {
        Account acc = new Account(Name = 'Contract List Account');
        insert acc;
        insert new Contract(
            AccountId = acc.Id,
            Status = 'Draft',
            StartDate = Date.today()
        );

        Test.startTest();
        List<Contract> contracts = ContractService.getContracts();
        Test.stopTest();

        System.assert(!contracts.isEmpty(), 'La liste des Contracts ne devrait pas être vide.');
    }

    @isTest
    static void testGetContractById() {
        Account acc = new Account(Name = 'Contract ById Account');
        insert acc;
        Contract ctr = new Contract(
            AccountId = acc.Id,
            Status = 'Draft',
            StartDate = Date.today()
        );
        insert ctr;

        Test.startTest();
        Contract result = ContractService.getContractById(ctr.Id);
        Test.stopTest();

        System.assertNotEquals(null, result, 'Un Contract aurait dû être trouvé.');
    }

    @isTest
    static void testUpdateContract() {
        Account acc = new Account(Name = 'Contract Update Account');
        insert acc;
        Contract ctr = new Contract(
            AccountId = acc.Id,
            Status = 'Draft',
            StartDate = Date.today(),
            ContractTerm = 12
        );
        insert ctr;

        ctr.ContractTerm = 24;

        Test.startTest();
        ContractService.updateContract(ctr);
        Test.stopTest();

        Contract result = [SELECT ContractTerm FROM Contract WHERE Id = :ctr.Id];
        System.assertEquals(24, result.ContractTerm);
    }

    @isTest
    static void testDeleteContract() {
        Account acc = new Account(Name = 'Contract Delete Account');
        insert acc;
        Contract ctr = new Contract(
            AccountId = acc.Id,
            Status = 'Draft',
            StartDate = Date.today()
        );
        insert ctr;

        Test.startTest();
        ContractService.deleteContract(ctr.Id);
        Test.stopTest();

        List<Contract> result = [SELECT Id FROM Contract WHERE Id = :ctr.Id];
        System.assertEquals(0, result.size(), 'Le Contract aurait dû être supprimé.');
    }
}