@isTest
private class TripTriggerHandlerTest {

    @isTest
    static void testValidDatesInsertSucceeds() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today(),
            End_Date__c = Date.today().addDays(5),
            Number_of_Participants__c = 15
        );

        Test.startTest();
        insert trip;
        Test.stopTest();

        Trip__c insertedTrip = [SELECT Id, Status__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertNotEquals(null, insertedTrip.Id, 'Le Trip aurait dû être créé avec des dates valides.');
    }

    @isTest
    static void testInvalidDatesThrowsError() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today(),
            End_Date__c = Date.today().addDays(-5), // fin avant début
            Number_of_Participants__c = 15
        );

        Test.startTest();
        try {
            insert trip;
            System.assert(false, 'Une exception aurait dû être levée pour des dates incohérentes.');
        } catch (DmlException e) {
            System.assert(
                e.getMessage().contains('La date de fin doit être postérieure à la date de début'),
                'Le message d\'erreur ne correspond pas à celui attendu.'
            );
        }
        Test.stopTest();
    }
}