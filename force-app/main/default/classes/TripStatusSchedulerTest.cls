@isTest
private class TripStatusSchedulerTest {

    @isTest
    static void testSchedulerExecutesBatch() {
        Test.startTest();
        String cronExp = '0 0 0 * * ?';
        System.schedule('Test Trip Status Scheduler', cronExp, new TripStatusScheduler());
        Test.stopTest();

        List<CronTrigger> jobs = [
            SELECT Id, CronExpression, State
            FROM CronTrigger
            WHERE CronJobDetail.Name = 'Test Trip Status Scheduler'
        ];
        System.assertEquals(1, jobs.size(), 'Le job planifié aurait dû être créé.');
    }
}