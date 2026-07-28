public with sharing class TripService {

    public static void createTripsFromOpportunities(List<Opportunity> opportunities) {
        List<Trip__c> tripsToInsert = new List<Trip__c>();

        for (Opportunity opp : opportunities) {
            Trip__c newTrip = new Trip__c(
                Status__c = 'À venir',
                Destination__c = opp.Destination__c,
                Start_Date__c = opp.Start_Date__c,
                End_Date__c = opp.End_Date__c,
                Number_of_Participants__c = opp.Number_of_Participants__c,
                Account__c = opp.AccountId,
                Opportunity__c = opp.Id
            );
            tripsToInsert.add(newTrip);
        }

        if (!tripsToInsert.isEmpty()) {
            insert tripsToInsert;
        }
    }

    public static List<Trip__c> getTrips() {
        return [SELECT Id, Name, Status__c, Destination__c, Start_Date__c, End_Date__c,
                       Number_of_Participants__c, Total_Cost__c, Account__c, Opportunity__c
                FROM Trip__c ORDER BY Start_Date__c ASC];
    }

    public static void updateTrip(Trip__c trip) {
        update trip;
    }

    public static void deleteTrip(Id tripId) {
        delete new Trip__c(Id = tripId);
    }
}