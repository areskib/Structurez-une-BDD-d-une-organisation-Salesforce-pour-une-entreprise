@isTest
private class OpportunityTriggerHandlerTest {

    @isTest
    static void testClosedWonCreatesTrip() {
        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Opportunity opp = new Opportunity(
            Name = 'Test Opp',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30),
            Destination__c = 'Marrakech',
            Start_Date__c = Date.today().addDays(60),
            End_Date__c = Date.today().addDays(65),
            Number_of_Participants__c = 20,
            Amount = 5000
        );
        insert opp;

        Test.startTest();
        opp.StageName = 'Closed Won';
        update opp;
        Test.stopTest();

        List<Trip__c> trips = [
            SELECT Id, Status__c, Destination__c, Start_Date__c, End_Date__c,
                   Number_of_Participants__c, Account__c, Opportunity__c
            FROM Trip__c WHERE Opportunity__c = :opp.Id
        ];

        System.assertEquals(1, trips.size(), 'Un seul Trip aurait dû être créé.');
        System.assertEquals('À venir', trips[0].Status__c);
        System.assertEquals('Marrakech', trips[0].Destination__c);
        System.assertEquals(acc.Id, trips[0].Account__c);
        System.assertEquals(opp.Id, trips[0].Opportunity__c);
    }

    @isTest
    static void testUpdateWithoutStageChangeDoesNotCreateDuplicateTrip() {
        Account acc = new Account(Name = 'Test Account 2');
        insert acc;

        Opportunity opp = new Opportunity(
            Name = 'Already Won Opp',
            AccountId = acc.Id,
            StageName = 'Closed Won',
            CloseDate = Date.today(),
            Destination__c = 'Dubai',
            Start_Date__c = Date.today().addDays(60),
            End_Date__c = Date.today().addDays(65),
            Number_of_Participants__c = 10,
            Amount = 3000
        );
        insert opp;

        Test.startTest();
        opp.Amount = 4000; // on modifie juste le montant, pas le stage
        update opp;
        Test.stopTest();

        List<Trip__c> trips = [SELECT Id FROM Trip__c WHERE Opportunity__c = :opp.Id];
        System.assertEquals(0, trips.size(), 'Aucun nouveau Trip ne devait être créé (pas de transition de stage).');
    }

    @isTest
    static void testOtherStageChangeDoesNotCreateTrip() {
        Account acc = new Account(Name = 'Test Account 3');
        insert acc;

        Opportunity opp = new Opportunity(
            Name = 'In Progress Opp',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30),
            Destination__c = 'Tokyo',
            Start_Date__c = Date.today().addDays(90),
            End_Date__c = Date.today().addDays(95),
            Number_of_Participants__c = 8,
            Amount = 2000
        );
        insert opp;

        Test.startTest();
        opp.StageName = 'Negotiation/Review';
        update opp;
        Test.stopTest();

        List<Trip__c> trips = [SELECT Id FROM Trip__c WHERE Opportunity__c = :opp.Id];
        System.assertEquals(0, trips.size(), 'Aucun Trip ne devait être créé pour un stage autre que Closed Won.');
    }
}