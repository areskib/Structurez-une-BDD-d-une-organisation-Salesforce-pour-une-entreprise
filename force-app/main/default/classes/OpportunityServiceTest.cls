@isTest
private class OpportunityServiceTest {

    @isTest
    static void testCreateOpportunity() {
        Account acc = new Account(Name = 'Opp Test Account');
        insert acc;

        Opportunity opp = new Opportunity(
            Name = 'CRUD Test Opp',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );

        Test.startTest();
        OpportunityService.createOpportunity(opp);
        Test.stopTest();

        Opportunity result = [SELECT Id, Name FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('CRUD Test Opp', result.Name);
    }

    @isTest
    static void testGetOpportunities() {
        Account acc = new Account(Name = 'Opp List Account');
        insert acc;
        insert new Opportunity(
            Name = 'List Test Opp',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );

        Test.startTest();
        List<Opportunity> opps = OpportunityService.getOpportunities();
        Test.stopTest();

        System.assert(!opps.isEmpty(), 'La liste des Opportunities ne devrait pas être vide.');
    }

    @isTest
    static void testGetOpportunityById() {
        Account acc = new Account(Name = 'Opp ById Account');
        insert acc;
        Opportunity opp = new Opportunity(
            Name = 'ById Test Opp',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );
        insert opp;

        Test.startTest();
        Opportunity result = OpportunityService.getOpportunityById(opp.Id);
        Test.stopTest();

        System.assertNotEquals(null, result, 'Une Opportunity aurait dû être trouvée.');
        System.assertEquals('ById Test Opp', result.Name);
    }

    @isTest
    static void testUpdateOpportunity() {
        Account acc = new Account(Name = 'Opp Update Account');
        insert acc;
        Opportunity opp = new Opportunity(
            Name = 'Before Update Opp',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );
        insert opp;

        opp.Name = 'After Update Opp';

        Test.startTest();
        OpportunityService.updateOpportunity(opp);
        Test.stopTest();

        Opportunity result = [SELECT Name FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('After Update Opp', result.Name);
    }

    @isTest
    static void testDeleteOpportunity() {
        Account acc = new Account(Name = 'Opp Delete Account');
        insert acc;
        Opportunity opp = new Opportunity(
            Name = 'To Delete Opp',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );
        insert opp;

        Test.startTest();
        OpportunityService.deleteOpportunity(opp.Id);
        Test.stopTest();

        List<Opportunity> result = [SELECT Id FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals(0, result.size(), 'L\'Opportunity aurait dû être supprimée.');
    }
}