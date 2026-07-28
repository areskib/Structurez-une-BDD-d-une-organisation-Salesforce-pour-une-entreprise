public with sharing class TripStatusBatch implements Database.Batchable<SObject> {

    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([
            SELECT Id, Status__c, Start_Date__c, End_Date__c, Number_of_Participants__c
            FROM Trip__c
            WHERE Status__c != 'Annulé'
        ]);
    }

    public void execute(Database.BatchableContext bc, List<Trip__c> scope) {
        Date today = Date.today();
        List<Trip__c> tripsToUpdate = new List<Trip__c>();

        for (Trip__c trip : scope) {
            String newStatus = trip.Status__c;

            // GGT-04 : annulation si moins de 10 participants à J-7
            Boolean isWithinOneWeek = trip.Start_Date__c != null
                && trip.Start_Date__c <= today.addDays(7)
                && trip.Start_Date__c >= today;
            Boolean notEnoughParticipants = trip.Number_of_Participants__c != null
                && trip.Number_of_Participants__c < 10;

            if (isWithinOneWeek && notEnoughParticipants) {
                newStatus = 'Annulé';
            }
            // GGT-05 : statut selon les dates (seulement si pas annulé)
            else if (trip.Start_Date__c != null && trip.End_Date__c != null) {
                if (today < trip.Start_Date__c) {
                    newStatus = 'À venir';
                } else if (today >= trip.Start_Date__c && today <= trip.End_Date__c) {
                    newStatus = 'En cours';
                } else if (today > trip.End_Date__c) {
                    newStatus = 'Terminé';
                }
            }

            if (newStatus != trip.Status__c) {
                trip.Status__c = newStatus;
                tripsToUpdate.add(trip);
            }
        }

        if (!tripsToUpdate.isEmpty()) {
            update tripsToUpdate;
        }
    }

    public void finish(Database.BatchableContext bc) {
        System.debug('TripStatusBatch terminé.');
    }
}