public with sharing class OpportunityTriggerHandler {
    public static void handleAfterUpdate(List<Opportunity> newOpps, Map<Id, Opportunity> oldOppsMap) {
        List<Opportunity> newlyWonOpps = new List<Opportunity>();

        for (Opportunity opp : newOpps) {
            Opportunity oldOpp = oldOppsMap.get(opp.Id);
            if (opp.StageName == 'Closed Won' && oldOpp.StageName != 'Closed Won') {
                newlyWonOpps.add(opp);
            }
        }

        if (!newlyWonOpps.isEmpty()) {
            TripService.createTripsFromOpportunities(newlyWonOpps);
        }
    }
}