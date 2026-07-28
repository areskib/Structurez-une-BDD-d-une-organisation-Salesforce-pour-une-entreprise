@isTest
private class TripStatusBatchTest {

    @isTest
    static void testTripCancelledWhenNotEnoughParticipantsWithinOneWeek() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(7),
            End_Date__c = Date.today().addDays(12),
            Number_of_Participants__c = 5,
            Status__c = 'À venir'
        );
        insert trip;

        Test.startTest();
        Database.executeBatch(new TripStatusBatch());
        Test.stopTest();

        Trip__c result = [SELECT Status__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals('Annulé', result.Status__c, 'Le Trip aurait dû être annulé (moins de 10 participants à J-7).');
    }

    @isTest
    static void testTripNotCancelledWhenEnoughParticipants() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(7),
            End_Date__c = Date.today().addDays(12),
            Number_of_Participants__c = 15,
            Status__c = 'À venir'
        );
        insert trip;

        Test.startTest();
        Database.executeBatch(new TripStatusBatch());
        Test.stopTest();

        Trip__c result = [SELECT Status__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals('À venir', result.Status__c, 'Le Trip ne devait pas être annulé (assez de participants).');
    }

    @isTest
    static void testTripStatusUpcoming() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(30), // loin, hors fenêtre GGT-04
            End_Date__c = Date.today().addDays(35),
            Number_of_Participants__c = 5,
            Status__c = 'Terminé' // valeur volontairement fausse au départ, pour vérifier que le batch corrige
        );
        insert trip;

        Test.startTest();
        Database.executeBatch(new TripStatusBatch());
        Test.stopTest();

        Trip__c result = [SELECT Status__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals('À venir', result.Status__c, 'Le Trip aurait dû passer à "À venir".');
    }

    @isTest
    static void testTripStatusInProgress() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(-2),
            End_Date__c = Date.today().addDays(3),
            Number_of_Participants__c = 20,
            Status__c = 'À venir'
        );
        insert trip;

        Test.startTest();
        Database.executeBatch(new TripStatusBatch());
        Test.stopTest();

        Trip__c result = [SELECT Status__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals('En cours', result.Status__c, 'Le Trip aurait dû passer à "En cours".');
    }

    @isTest
    static void testTripStatusCompleted() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(-10),
            End_Date__c = Date.today().addDays(-2),
            Number_of_Participants__c = 20,
            Status__c = 'En cours'
        );
        insert trip;

        Test.startTest();
        Database.executeBatch(new TripStatusBatch());
        Test.stopTest();

        Trip__c result = [SELECT Status__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals('Terminé', result.Status__c, 'Le Trip aurait dû passer à "Terminé".');
    }

    @isTest
    static void testCancelledTripNotReprocessed() {
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(-10),
            End_Date__c = Date.today().addDays(-2), // dates qui donneraient "Terminé" si retraité
            Number_of_Participants__c = 20,
            Status__c = 'Annulé'
        );
        insert trip;

        Test.startTest();
        Database.executeBatch(new TripStatusBatch());
        Test.stopTest();

        Trip__c result = [SELECT Status__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals('Annulé', result.Status__c, 'Un Trip déjà annulé ne doit pas être retraité par le batch.');
    }
}