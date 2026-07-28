@isTest
private class TripServiceTest {

    @isTest
    static void testGetTrips() {
        Account acc = new Account(Name = 'Trip List Account');
        insert acc;
        insert new Trip__c(
            Start_Date__c = Date.today().addDays(10),
            End_Date__c = Date.today().addDays(15),
            Number_of_Participants__c = 20,
            Account__c = acc.Id,
            Status__c = 'À venir'
        );

        Test.startTest();
        List<Trip__c> trips = TripService.getTrips();
        Test.stopTest();

        System.assert(!trips.isEmpty(), 'La liste des Trips ne devrait pas être vide.');
    }

    @isTest
    static void testUpdateTrip() {
        Account acc = new Account(Name = 'Trip Update Account');
        insert acc;
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(10),
            End_Date__c = Date.today().addDays(15),
            Number_of_Participants__c = 20,
            Account__c = acc.Id,
            Status__c = 'À venir',
            Destination__c = 'Rome'
        );
        insert trip;

        trip.Destination__c = 'Venise';

        Test.startTest();
        TripService.updateTrip(trip);
        Test.stopTest();

        Trip__c result = [SELECT Destination__c FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals('Venise', result.Destination__c);
    }

    @isTest
    static void testDeleteTrip() {
        Account acc = new Account(Name = 'Trip Delete Account');
        insert acc;
        Trip__c trip = new Trip__c(
            Start_Date__c = Date.today().addDays(10),
            End_Date__c = Date.today().addDays(15),
            Number_of_Participants__c = 20,
            Account__c = acc.Id,
            Status__c = 'À venir'
        );
        insert trip;

        Test.startTest();
        TripService.deleteTrip(trip.Id);
        Test.stopTest();

        List<Trip__c> result = [SELECT Id FROM Trip__c WHERE Id = :trip.Id];
        System.assertEquals(0, result.size(), 'Le Trip aurait dû être supprimé.');
    }
}