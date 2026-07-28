public with sharing class OpportunityService {

    public static List<Opportunity> getOpportunities() {
        return [SELECT Id, Name, StageName, Amount, CloseDate, AccountId,
                       Destination__c, Start_Date__c, End_Date__c, Number_of_Participants__c
                FROM Opportunity ORDER BY CloseDate DESC];
    }

    public static Opportunity getOpportunityById(Id oppId) {
        List<Opportunity> opps = [SELECT Id, Name, StageName, Amount, CloseDate, AccountId,
                                          Destination__c, Start_Date__c, End_Date__c, Number_of_Participants__c
                                   FROM Opportunity WHERE Id = :oppId];
        return opps.isEmpty() ? null : opps[0];
    }

    public static void createOpportunity(Opportunity opp) {
        insert opp;
    }

    public static void updateOpportunity(Opportunity opp) {
        update opp;
    }

    public static void deleteOpportunity(Id oppId) {
        delete new Opportunity(Id = oppId);
    }
}