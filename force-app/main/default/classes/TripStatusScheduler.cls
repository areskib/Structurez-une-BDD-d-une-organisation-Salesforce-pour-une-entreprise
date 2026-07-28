public with sharing class TripStatusScheduler implements Schedulable {
    public void execute(SchedulableContext sc) {
        Database.executeBatch(new TripStatusBatch());
    }
}